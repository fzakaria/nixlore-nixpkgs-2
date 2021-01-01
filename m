From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Fri, 01 Jan 2021 17:03:45 +0000
Message-ID: <108032.rc550786321@nixpkgs.nixlore.dev>
In-Reply-To: <108032.rc550501341@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.rc550501341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550786321
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,63 @@ stdenv.mkDerivation {
>        --replace \
>        "find_program('objcopy'" \
>        "find_program('${stdenv.cc.bintools.targetPrefix}objcopy'"
> +  '' + (let
> +
> +    # To get a list of dynamically loaded libraries issue something like
> +    # `grep -ri 'dlopen("lib' $src` and update the below list.
> +    dlopenLibs = [

IMHO if someone wants to work on a newer systemd version, that requires more than a few patch statements, that you can easily fit into prePatch, they should just fork nixpkgs for now. There is no point in incentivizing running (even more) downstream variants of systemd on NixOS beyond the current amount of customization. It also isn't like systemd is useless if you disable these new modificaitons. You might just run into weird runtime errors but those are then on you and not on us.
