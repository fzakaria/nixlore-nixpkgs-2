From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Thu, 31 Dec 2020 13:23:15 +0000
Message-ID: <108032.rc550482341@nixpkgs.nixlore.dev>
In-Reply-To: <108032.rc550475475@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.rc550475475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550482341
X-GitHub-Login: andir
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

The intention is to always fail unless we handle this explicitly. For option feature we should *explicitly* disable it and not just leave it dangling in the source code.

The libfido2 case is interesting. No idea why it doesn't fail right now :thinking:.
