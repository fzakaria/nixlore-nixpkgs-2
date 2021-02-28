From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnbd: init at 1.7.2
Date: Sun, 28 Feb 2021 04:25:39 +0000
Message-ID: <114612.rc584231629@nixpkgs.nixlore.dev>
In-Reply-To: <114612.patch.c6f991fa7e34@nixpkgs.nixlore.dev>
References: <114612@nixpkgs.nixlore.dev> <114612.patch.c6f991fa7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114612#discussion_r584231629
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      - Shell (nbdsh) for command line and scripting.
> +    '';
> +    license = with licenses; lgpl21Plus;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = with platforms; linux;
> +  };
> +}
> +# TODO: Bash completion

I think you can install the completions with 
```diff
diff --git c/pkgs/development/libraries/libnbd/default.nix i/pkgs/development/libraries/libnbd/default.nix
index 1c2c9a3bc9e..3d147407a8a 100644
--- c/pkgs/development/libraries/libnbd/default.nix
+++ i/pkgs/development/libraries/libnbd/default.nix
@@ -6,6 +6,7 @@
 , libxml2
 , fuse
 , gnutls
+, bash-completion
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     perl
+    bash-completion
   ];
   buildInputs = [
     fuse
@@ -27,6 +29,8 @@ stdenv.mkDerivation rec {
     libxml2
   ];
 
+  installFlags = [ "bashcompdir=$(out)/share/bash-completion/completions" ];
+
   meta = with lib; {
     homepage = "https://gitlab.com/nbdkit/libnbd";
     description = "Network Block Device client library in userspace";
```
