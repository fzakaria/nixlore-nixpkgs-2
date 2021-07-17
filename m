From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password-gui: 8.0.34 - 8.1.1
Date: Sat, 17 Jul 2021 19:05:57 +0000
Message-ID: <130270.rc671732450@nixpkgs.nixlore.dev>
In-Reply-To: <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev> <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270#discussion_r671732450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -95,8 +96,12 @@ stdenv.mkDerivation rec {
>          patchelf --set-rpath ${rpath}:$out/share/1password $file
>        done
>  
> +      # I'm adding udev to the LD_LIBRARY_PATH. Electron is trying to open it
> +      # via dlopen(), and for some reason that doesn't seem to be impacted from the
> +      # rpath.

```suggestion
      # Electron is trying to open udev via dlopen()
      # and for some reason that doesn't seem to be impacted from the rpath.
      # Adding udev to LD_LIBRARY_PATH fixes that.
```
