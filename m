From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault{,-bin}: 1.7.3 -> 1.8.0
Date: Sat, 31 Jul 2021 04:35:04 +0000
Message-ID: <131874.rc680304793@nixpkgs.nixlore.dev>
In-Reply-To: <131874.rc678943520@nixpkgs.nixlore.dev>
References: <131874@nixpkgs.nixlore.dev> <131874.rc678943520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131874#discussion_r680304793
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
> @@ -1,27 +1,35 @@
> [...]
> +  preBuild = ''
> +    buildFlagsArray+=(
> +      "-tags=vault"
> +      "-ldflags=\
> +        -s -w \
> +        -X github.com/hashicorp/vault/sdk/version.GitCommit=${src.rev} \
> +        -X github.com/hashicorp/vault/sdk/version.Version=${version} \
> +        -X github.com/hashicorp/vault/sdk/version.VersionPrerelease=")

Need to move them out of `preBuild`.
```diff
diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index d502cc779c2..e5b8b370ff3 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -21,15 +21,14 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
 
-  preBuild = ''
-    buildFlagsArray+=(
-      "-tags=vault"
-      "-ldflags=\
-        -s -w \
-        -X github.com/hashicorp/vault/sdk/version.GitCommit=${src.rev} \
-        -X github.com/hashicorp/vault/sdk/version.Version=${version} \
-        -X github.com/hashicorp/vault/sdk/version.VersionPrerelease=")
-  '';
+  buildFlagsArray = [ "-tags=vault" ];
+
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/hashicorp/vault/sdk/version.GitCommit=${src.rev}"
+    "-X github.com/hashicorp/vault/sdk/version.Version=${version}"
+    "-X github.com/hashicorp/vault/sdk/version.VersionPrerelease="
+  ];
 
   postInstall = ''
     echo "complete -C $out/bin/vault vault" > vault.bash
```
