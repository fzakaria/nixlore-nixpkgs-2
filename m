From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Sun, 06 Mar 2022 21:33:52 +0000
Message-ID: <163062.c1060043404@nixpkgs.nixlore.dev>
In-Reply-To: <163062@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#issuecomment-1060043404
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if I enable the tests : 

```
make: Leaving directory '/build/source/sdk/python'
note: keeping build directory '/tmp/nix-build-python3.9-pulumi-3.25.1.drv-29'
error: builder for '/nix/store/4vpd6anhk7gfgifg2i993qsrgikahf0x-python3.9-pulumi-3.25.1.drv' failed with exit code 2;
       last 30 log lines:
       > ../go/common/resource/plugin/plugin.go:30:2: github.com/grpc-ecosystem/grpc-opentracing@v0.0.0-20180507213350-8e809c8a8645: Get "https://proxy.golang.org/github.com/grpc-ecosystem/grpc-opentracing/@v/v0.0.0-20180507213350-8e809c8a8645.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../go/common/resource/plugin/host.go:21:2: github.com/hashicorp/go-multierror@v1.0.0: Get "https://proxy.golang.org/github.com/hashicorp/go-multierror/@v/v1.0.0.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:50215->[::1]:53: read: connection refused
       > ../go/common/resource/plugin/context.go:21:2: github.com/opentracing/opentracing-go@v1.1.0: Get "https://proxy.golang.org/github.com/opentracing/opentracing-go/@v/v1.1.0.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:38423->[::1]:53: read: connection refused
       > cmd/pulumi-language-python/main.go:42:2: github.com/pkg/errors@v0.9.1: Get "https://proxy.golang.org/github.com/pkg/errors/@v/v0.9.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../go/common/util/cmdutil/console.go:24:2: github.com/rivo/uniseg@v0.2.0: Get "https://proxy.golang.org/github.com/rivo/uniseg/@v/v0.2.0.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:38423->[::1]:53: read: connection refused
       > ../go/common/util/fsutil/lock.go:20:2: github.com/rogpeppe/go-internal@v1.8.1: Get "https://proxy.golang.org/github.com/rogpeppe/go-internal/@v/v1.8.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../go/common/util/archive/ignorer_gitignore.go:21:2: github.com/sabhiram/go-gitignore@v0.0.0-20180611051255-d3107576ba94: Get "https://proxy.golang.org/github.com/sabhiram/go-gitignore/@v/v0.0.0-20180611051255-d3107576ba94.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:56773->[::1]:53: read: connection refused
       > ../go/common/util/cmdutil/args.go:21:2: github.com/spf13/cobra@v1.0.0: Get "https://proxy.golang.org/github.com/spf13/cobra/@v/v1.0.0.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:38423->[::1]:53: read: connection refused
       > ../go/common/workspace/templates.go:27:2: github.com/texttheater/golang-levenshtein@v0.0.0-20191208221605-eb6844b05fc6: Get "https://proxy.golang.org/github.com/texttheater/golang-levenshtein/@v/v0.0.0-20191208221605-eb6844b05fc6.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:50215->[::1]:53: read: connection refused
       > ../go/common/workspace/paths.go:24:2: github.com/tweekmonster/luser@v0.0.0-20161003172636-3fa38070dbd7: Get "https://proxy.golang.org/github.com/tweekmonster/luser/@v/v0.0.0-20161003172636-3fa38070dbd7.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:34956->[::1]:53: read: connection refused
       > ../go/common/util/cmdutil/trace.go:31:2: github.com/uber/jaeger-client-go@v2.22.1+incompatible: Get "https://proxy.golang.org/github.com/uber/jaeger-client-go/@v/v2.22.1+incompatible.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:50215->[::1]:53: read: connection refused
       > ../go/common/util/cmdutil/trace.go:32:2: github.com/uber/jaeger-client-go@v2.22.1+incompatible: Get "https://proxy.golang.org/github.com/uber/jaeger-client-go/@v/v2.22.1+incompatible.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:50215->[::1]:53: read: connection refused
       > ../go/common/resource/config/crypt.go:28:2: golang.org/x/crypto@v0.0.0-20200317142112-1b76d66859c6: Get "https://proxy.golang.org/golang.org/x/crypto/@v/v0.0.0-20200317142112-1b76d66859c6.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:50215->[::1]:53: read: connection refused
       > ../go/common/util/cmdutil/console.go:25:2: golang.org/x/crypto@v0.0.0-20200317142112-1b76d66859c6: Get "https://proxy.golang.org/golang.org/x/crypto/@v/v0.0.0-20200317142112-1b76d66859c6.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:50215->[::1]:53: read: connection refused
       > ../go/common/resource/plugin/host_server.go:23:2: golang.org/x/net@v0.0.0-20200602114024-627f9648deb9: Get "https://proxy.golang.org/golang.org/x/net/@v/v0.0.0-20200602114024-627f9648deb9.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:38423->[::1]:53: read: connection refused
       > ../go/common/util/rpcutil/interceptor.go:24:2: google.golang.org/grpc@v1.29.1: Get "https://proxy.golang.org/google.golang.org/grpc/@v/v1.29.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../proto/go/analyzer.pb.go:13:2: google.golang.org/grpc@v1.29.1: Get "https://proxy.golang.org/google.golang.org/grpc/@v/v1.29.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../go/common/resource/plugin/plugin.go:36:2: google.golang.org/grpc@v1.29.1: Get "https://proxy.golang.org/google.golang.org/grpc/@v/v1.29.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../go/common/util/rpcutil/interceptor.go:25:2: google.golang.org/grpc@v1.29.1: Get "https://proxy.golang.org/google.golang.org/grpc/@v/v1.29.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../go/common/util/rpcutil/serve.go:26:2: google.golang.org/grpc@v1.29.1: Get "https://proxy.golang.org/google.golang.org/grpc/@v/v1.29.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../proto/go/analyzer.pb.go:14:2: google.golang.org/grpc@v1.29.1: Get "https://proxy.golang.org/google.golang.org/grpc/@v/v1.29.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:46494->[::1]:53: read: connection refused
       > ../go/common/util/gitutil/git.go:27:2: gopkg.in/src-d/go-git.v4@v4.13.1: Get "https://proxy.golang.org/gopkg.in/src-d/go-git.v4/@v/v4.13.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:34956->[::1]:53: read: connection refused
       > ../go/common/util/gitutil/git.go:28:2: gopkg.in/src-d/go-git.v4@v4.13.1: Get "https://proxy.golang.org/gopkg.in/src-d/go-git.v4/@v/v4.13.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:34956->[::1]:53: read: connection refused
       > ../go/common/util/gitutil/git.go:29:2: gopkg.in/src-d/go-git.v4@v4.13.1: Get "https://proxy.golang.org/gopkg.in/src-d/go-git.v4/@v/v4.13.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:34956->[::1]:53: read: connection refused
       > ../go/common/util/gitutil/git.go:30:2: gopkg.in/src-d/go-git.v4@v4.13.1: Get "https://proxy.golang.org/gopkg.in/src-d/go-git.v4/@v/v4.13.1.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:34956->[::1]:53: read: connection refused
       > ../go/common/encoding/marshal.go:22:2: gopkg.in/yaml.v2@v2.2.8: Get "https://proxy.golang.org/gopkg.in/yaml.v2/@v/v2.2.8.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:56773->[::1]:53: read: connection refused
       > ../go/common/util/cmdutil/trace.go:33:2: sourcegraph.com/sourcegraph/appdash@v0.0.0-20190731080439-ebfcffb1b5c0: Get "https://proxy.golang.org/sourcegraph.com/sourcegraph/appdash/@v/v0.0.0-20190731080439-ebfcffb1b5c0.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:56773->[::1]:53: read: connection refused
       > ../go/common/util/cmdutil/trace.go:34:2: sourcegraph.com/sourcegraph/appdash@v0.0.0-20190731080439-ebfcffb1b5c0: Get "https://proxy.golang.org/sourcegraph.com/sourcegraph/appdash/@v/v0.0.0-20190731080439-ebfcffb1b5c0.zip": dial tcp: lookup proxy.golang.org on [::1]:53: read udp [::1]:56773->[::1]:53: read: connection refused
       > make: *** [Makefile:34: build_plugin] Error 1
       > make: Leaving directory '/build/source/sdk/python'
       For full logs, run 'nix log /nix/store/4vpd6anhk7gfgifg2i993qsrgikahf0x-python3.9-pulumi-3.25.1.drv'.
````

pulumi-language-python it is called in sdk/python/lib/test/langhost/util.py via 
```
    def _create_language_host(self, port):
        exec_path = path.join(path.dirname(__file__), "..", "..", "..", "cmd", "pulumi-language-python-exec")
        proc = subprocess.Popen(
            ["pulumi-language-python", "--use-executor", exec_path, "localhost:%d" % port],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE)
```
