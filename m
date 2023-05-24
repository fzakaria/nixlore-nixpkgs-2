From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Wed, 24 May 2023 22:45:11 +0000
Message-ID: <222354.c1562020769@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1562020769
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I ported the existing patch over to a middleware handler and I was going to write a long comment about the various tradeoffs involved but [I'm not certain that we can actually do what we need inside a middleware handler](https://github.com/caddyserver/caddy/pull/5556#issuecomment-1562007790) (at least without duplicating a bunch of path resolution logic from Caddy) in the first place.

I was going to say that relying on `caddy adapt` to inject the module is going to be a pain because Caddyfile parsing depends on the Caddy modules you have bundled, so if someone sets `services.caddy.package` then maybe we can't get the native host version of that Caddy and even if we can it'd require compiling the whole thing twice. Additionally, it won't work with running `caddy(1)` manually to test things or to use `caddy file-server` (but that might be ok-ish if the ETag/Last-Modified removal are handled upstream). But for it to even work at all requires being able to set the ETag header in a module after the static files handler sets the relevant context variables, which I'm not sure how to do (the deferred `HeaderOps` stuff doesn't seem adequate).

I had two potential alternatives for that. One was to keep a patch around like this, which is gross but probably easy to maintain:

```diff
diff --git a/modules/caddyhttp/routes.go b/modules/caddyhttp/routes.go
index 9be3d01a..cc7ad188 100644
--- a/modules/caddyhttp/routes.go
+++ b/modules/caddyhttp/routes.go
@@ -156,6 +156,13 @@ func (r *Route) ProvisionHandlers(ctx caddy.Context, metrics *Metrics) error {
                return fmt.Errorf("loading handler modules: %v", err)
        }
        for _, handler := range handlersIface.([]any) {
+               if handler.(caddy.Module).CaddyModule().ID == "http.handlers.file_server" {
+                       nixHandler, err := ctx.LoadModuleByID("http.handlers.nix_store_etag", nil)
+                       if err != nil {
+                               return fmt.Errorf("loading Nix store ETag handler: %v", err)
+                       }
+                       r.Handlers = append(r.Handlers, nixHandler.(MiddlewareHandler))
+               }
                r.Handlers = append(r.Handlers, handler.(MiddlewareHandler))
        }
 
```

...and the other was just to keep patching `staticfiles.go` directly, which I guess I've circled back around to feeling like is probably the best and maybe the only option. It'd be a matter of patching `calculateEtag` (and deleting the `Last-Modified` header; done for us if https://github.com/caddyserver/caddy/pull/5556/commits/299c84706730d18bf10946460e52b914414331fc goes upstream, otherwise we can just incorporate it into the patch), which should be pretty easy to maintain as that function shouldn't change often (except when we ask for an upstream special case that turns out to not really get us closer to our goal anyway :/).

(Also the current patch is broken when serving precompressed files. Not sure if that's a problem carried over from my previous PR or if the support for that is new.)
