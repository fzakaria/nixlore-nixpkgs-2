From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-freeze-filter: init at 0.3.3
Date: Mon, 28 Aug 2023 11:08:26 +0000
Message-ID: <251613.rc1307286438@nixpkgs.nixlore.dev>
In-Reply-To: <251613.patch.fc0e6da3781a@nixpkgs.nixlore.dev>
References: <251613@nixpkgs.nixlore.dev> <251613.patch.fc0e6da3781a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251613#discussion_r1307286438
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
> @@ -0,0 +1,42 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, cmake
> +, obs-studio
> +, qtbase
> +}:
> +
> +stdenv.mkDerivation rec {

The `finalAttrs`-pattern is currently preferred over `rec` when using `stdenv.mkDerivation`.
See https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes

```patch
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
index 33e0ee2cbef7..350c9b8ad088 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
@@ -6,13 +6,14 @@
 , qtbase
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-freeze-filter";
   version = "0.3.3";
+
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-freeze-filter";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-CaHBTfdk8VFjmiclG61elj35glQafgz5B4ENo+7J35o=";
     fetchSubmodules = true;
   };
@@ -39,4 +40,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ pschmitt ];
   };
-}
+})
```
