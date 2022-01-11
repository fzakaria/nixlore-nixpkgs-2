From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.sounddevice:_0.4.3_=E2=86=92_0.?= =?utf-8?q?4.4,_fix_on_darwin?=
Date: Tue, 11 Jan 2022 16:22:38 +0000
Message-ID: <154594.rc782313319@nixpkgs.nixlore.dev>
In-Reply-To: <154594.patch.cde1fedd0b3d@nixpkgs.nixlore.dev>
References: <154594@nixpkgs.nixlore.dev> <154594.patch.cde1fedd0b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154594#discussion_r782313319
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sounddevice/default.nix b/pkgs/development/python-modules/sounddevice/default.nix
> @@ -28,7 +29,7 @@ buildPythonPackage rec {
>    patches = [
>      (substituteAll {
>        src = ./fix-portaudio-library-path.patch;
> -      portaudio = "${portaudio}/lib/libportaudio.so.2";
> +      portaudio = "${portaudio}/lib/libportaudio.${if stdenv.isDarwin then "dylib" else "so"}";

```suggestion
      portaudio = "${portaudio}/lib/libportaudio.${stdenv.hostPlatform.extensions.sharedLibrary}";
```
