From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: support overriding manifests
Date: Thu, 05 Nov 2026 04:49:06 +0000
Message-ID: <251288.c6649965880@nixpkgs.nixlore.dev>
In-Reply-To: <251288@nixpkgs.nixlore.dev>
References: <251288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251288#issuecomment-6649965880
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is supported now?

```bash
$ git diff --staged
diff --git a/overlay.nix b/overlay.nix
new file mode 100644
index 000000000000..4fcd539fb474
--- /dev/null
+++ b/overlay.nix
@@ -0,0 +1,7 @@
+final: prev: {
+  cudaPackages = prev.cudaPackages.override (old: {
+    manifests = old.manifests // {
+      cuda = prev.lib.importJSON ./my-manifest.json;
+    };
+  });
+}

$ nix-build --no-out-link -A cudaPackages.cuda_cudart --arg config '{ allowUnfree = true; cudaSupport = true; }'
/nix/store/jxbk61wyavpw40855lyhmpil4f90q45h-cuda13.4-cuda_cudart-13.4.92

$ nix-build --no-out-link -A cudaPackages.cuda_cudart --arg config '{ allowUnfree = true; cudaSupport = true; }' --arg overlays '[ (import /tmp/claude-1000/-home-reap-Desktop-nixpkgs/c23520ef-16b3-4023-abb9-b8f53c124319/scratchpad/mf/overlay.nix) ]'
/nix/store/8kz6z77ad4wk5idmr597ipp1chaq4n0s-cuda13.4-cuda_cudart-13.3.29
```
