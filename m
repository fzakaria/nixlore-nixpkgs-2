From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Mon, 07 Feb 2022 08:10:26 +0000
Message-ID: <158089.rc800398286@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc800383788@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc800383788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r800398286
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -260,32 +244,74 @@ stdenv.mkDerivation rec {
> [...]
> +  # We override most of buildPhase due to peculiarities in k3s's build.
> +  # Specifically, it has a 'go generate' which runs part of the package. See
> +  # this comment:
> +  # https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799965694
> +  # So, why do we use buildGoModule at all? For the `vendorSha256` / `go mod download` stuff primarily.
> +  buildPhase = ''
> +    # checkPhase expects this to be defined
> +    getGoDirs() {

`subPackages` and `installPhase` are a no op now.

Untested but should work.

```diff
diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index c2af919319d..6ce1142fe40 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -221,7 +221,6 @@ buildGoModule rec {
   version = k3sVersion;
 
   src = k3sRepo;
-  subPackages = [ "cmd/k3s" ];
   proxyVendor = true;
   vendorSha256 = "sha256-8Yp9csyRNSYi9wo8E8mF8cu92wG1t3l18wJ8Y4L7HEA=";
 
@@ -289,14 +288,13 @@ buildGoModule rec {
     # use ./scripts/package-cli to run 'go generate' + 'go build'
 
     ./scripts/package-cli
-    mkdir -p $out/bin
-    mv dist/artifacts/k3s $out/bin/k3s
   '';
 
   # Otherwise it depends on 'getGoDirs', which is normally set in buildPhase
   doCheck = false;
 
-  postInstall = ''
+  installPhase = ''
+    install dist/artifacts/k3s -Dt $out/bin
     wrapProgram $out/bin/k3s \
       --prefix PATH : ${lib.makeBinPath k3sRuntimeDeps} \
       --prefix PATH : "$out/bin"

```
