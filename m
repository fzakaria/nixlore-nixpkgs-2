From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Thu, 31 Dec 2020 12:42:06 +0000
Message-ID: <108032.rc550475475@nixpkgs.nixlore.dev>
In-Reply-To: <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.patch.494ed4d6ee6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550475475
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,63 @@ stdenv.mkDerivation {
> [...]
> +      done
> +    '';
> +  in # patch all the dlopen calls to contain absolute paths to the libraries
> +  lib.concatMapStringsSep "\n" patchDlOpen dlopenLibs)
> +  # finally ensure that there are no left-over dlopen calls that we didn't handle
> +  + ''
> +    if grep -qr 'dlopen("[^/]' src; then
> +      echo "Found unhandled dlopen calls: "

Wouldn't this always fail?  E.g. `homed` `dlopen`s  `libfido2`; it is not in the list; but also we do not compile `systemd` with `homed` support.
