From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modules: Nicer nice level handling
Date: Mon, 02 Aug 2021 17:26:05 +0000
Message-ID: <122847.rc681146585@nixpkgs.nixlore.dev>
In-Reply-To: <122847.patch.d69c89ed4ebc@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev> <122847.patch.d69c89ed4ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847#discussion_r681146585
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -51,6 +51,10 @@ let
>      '';
>  in
>  {
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "btrbk" "niceness" ] [ "services" "btrbk" "daemonNiceLevel" ])

You need to grab `mkRenamedOptionModule` from the `lib` set before using it. I think this is causing both test failures.
