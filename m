From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Tue, 28 Jun 2022 18:15:18 +0000
Message-ID: <179467.c1169064454@nixpkgs.nixlore.dev>
In-Reply-To: <179467@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#issuecomment-1169064454
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, if someone is interested and finds what's going on, this is the diff on top of this PR to generate the completions:

```diff
diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
index a42c9b26976..bf59fee42ec 100644
--- a/pkgs/misc/fastly/default.nix
+++ b/pkgs/misc/fastly/default.nix
@@ -45,6 +45,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';

+  postInstall = ''
+    $out/bin/fastly --completion-script-bash > fastly.bash
+    $out/bin/fastly --completion-script-zsh > fastly.zsh
+    installShellCompletion fastly.{bash,zsh}
+  '';
+
   meta = with lib; {
     description = "Command line tool for interacting with the Fastly API";
     license = licenses.asl20;
```

When trying to build it on `x86_64-linux` I get:

```
...
no Makefile, doing nothing
installing
/nix/store/n4rm9iyf5prbgxzjhv8gsxmxcxprga9x-stdenv-linux/setup: line 86: /nix/store/b099q1nr2lh5c8n23rsjcrp0zx7jv7w1-fastly-3.1.0/bin/fastly: No such file or directory
error: builder for '/nix/store/pb6qg76izdd16b6zkh2jmrxg8aj40y0n-fastly-3.1.0.drv' failed with exit code 127
```

I can change it to use `buildGoModule` but there's something odd here still... this very same derivation works just fine under `x86_64-darwin`.
