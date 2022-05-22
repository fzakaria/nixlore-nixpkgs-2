From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix paths in catalog
Date: Sun, 22 May 2022 21:04:42 +0000
Message-ID: <174043.rc878925679@nixpkgs.nixlore.dev>
In-Reply-To: <174043.patch.c49dc99e1132@nixpkgs.nixlore.dev>
References: <174043@nixpkgs.nixlore.dev> <174043.patch.c49dc99e1132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174043#discussion_r878925679
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -98,6 +102,11 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  makeFlags = [
> +    # Fix paths in XML catalog broken by mismatching build/install datadir.
> +    "dtddir=${placeholder "out"}/share/xml/dbus-1"

Alternative might be a more targetted approach by overriding `"dbusdatadir=${placeholder "out"}/share/dbus-1"` in `installFlags` and `"dbusdatadir=${placeholder "out"}/etc/dbus-1"` in `makeFlags`, instead of setting custom `datadir`.

Ideally, we would just drop the custom `datadir` altogether. Unfortunately, it caused issues in the past and got reverted: https://github.com/NixOS/nixpkgs/commit/b3b123a104f448e1f377b162cbd52af461fdecb2
