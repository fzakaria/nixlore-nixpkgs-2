From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Wed, 24 May 2023 23:07:39 +0000
Message-ID: <222354.c1562037220@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1562037220
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's several times longer than the direct patch and not the most elegant thing in the world, but...
```go
package caddy_nix_store_etag_middleware

import (
	"context"
	"crypto/sha512"
	"encoding/hex"
	"io/fs"
	"net/http"
	"path/filepath"
	"strings"

	"github.com/caddyserver/caddy/v2"
	"github.com/caddyserver/caddy/v2/modules/caddyhttp"
	"github.com/caddyserver/caddy/v2/modules/caddyhttp/fileserver"
)

func init() {
	caddy.RegisterModule(Middleware{})
}

type Middleware struct{}

type responseWriterWrapper struct {
	*caddyhttp.ResponseWriterWrapper
	ctx         context.Context
	wroteHeader bool
}

func (Middleware) CaddyModule() caddy.ModuleInfo {
	return caddy.ModuleInfo{
		ID:  "http.handlers.nix_store_etag",
		New: func() caddy.Module { return new(Middleware) },
	}
}

func (m Middleware) ServeHTTP(w http.ResponseWriter, r *http.Request, next caddyhttp.Handler) error {
	w = &responseWriterWrapper{
		ResponseWriterWrapper: &caddyhttp.ResponseWriterWrapper{ResponseWriter: w},
		ctx:                   r.Context(),
		wroteHeader:           false,
	}
	return next.ServeHTTP(w, r)
}

func (rww *responseWriterWrapper) WriteHeader(status int) {
	if rww.wroteHeader {
		return
	}
	// 1xx responses aren't final; just informational
	if status < 100 || status > 199 {
		rww.wroteHeader = true
	}
	rww.setEtag()
	rww.ResponseWriterWrapper.WriteHeader(status)
}

func (rww *responseWriterWrapper) setEtag() {
	info, _ := caddyhttp.GetVar(rww.ctx, fileserver.StaticFileInfoVarKey).(fs.FileInfo)
	if info == nil {
		return
	}

	// Nix store files have mtime = 1
	if info.ModTime().Unix() != 1 {
		return
	}

	path, ok := caddyhttp.GetVar(rww.ctx, fileserver.StaticFilePathVarKey).(string)
	if !ok {
		return
	}

	var err error

	// avoid running filepath.Abs unless necessary, as it calls
	// filepath.Clean which is (relatively) expensive
	if !filepath.IsAbs(path) {
		path, err = filepath.Abs(path)
		if err != nil {
			return
		}
	}

	const storePrefix = "/nix/store/"

	if !strings.HasPrefix(path, storePrefix) {
		// Since mtime = 1, most likely a link into the store, e.g.:
		//
		//     /var/www/element.example.com
		//       -> /nix/store/00000000000000000000000000000000-element-web
		//
		// Note that filepath.EvalSymlinks is relatively expensive (~15 µs in
		// an HTTP/2 microbenchmark while testing this patch), so you probably
		// want to avoid relying on this codepath if you're optimizing for raw
		// request throughput (i.e., don't serve any mtime = 1 files that
		// aren't explicitly rooted in a derivation or explicit /nix/store
		// path in the Caddy configuration).
		path, err = filepath.EvalSymlinks(path)
		if err != nil || !strings.HasPrefix(path, storePrefix) {
			return
		}
	}

	// Hash the entire path so that ETag changes when switching /foo from:
	//     /nix/store/00000000000000000000000000000000-www/a/foo
	// to:
	//     /nix/store/00000000000000000000000000000000-www/b/foo
	pathDigest := sha512.Sum512_224([]byte(path))
	rww.ResponseWriterWrapper.Header().Set("Etag", `"`+hex.EncodeToString(pathDigest[:])+`"`)
}

func (rww *responseWriterWrapper) Write(d []byte) (int, error) {
	if !rww.wroteHeader {
		rww.WriteHeader(http.StatusOK)
	}
	return rww.ResponseWriterWrapper.Write(d)
}

var (
	_ caddyhttp.MiddlewareHandler = (*Middleware)(nil)
)
```
If we do decide to go with one of the middleware-using routes we should probably repeat the benchmarks from the last PR just to check that all this additional indirection doesn't make performance worse.
