From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: validate the values of systemd.services.<name>.after
Date: Sun, 30 Jan 2022 16:14:21 +0000
Message-ID: <152372.rc795208988@nixpkgs.nixlore.dev>
In-Reply-To: <152372.patch.2a37dd8ab3c9@nixpkgs.nixlore.dev>
References: <152372@nixpkgs.nixlore.dev> <152372.patch.2a37dd8ab3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152372#discussion_r795208988
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -11,6 +11,9 @@ in rec {
>  
>    mkPathSafeName = lib.replaceChars ["@" ":" "\\" "[" "]"] ["-" "-" "-" "" ""];
>  
> +  # a type for options that take a unit name
> +  unitNameType = types.strMatching "[a-zA-Z0-9@%:_.\\-]+[.](service|socket|device|mount|automount|swap|target|path|timer|scope|slice)";

How did you come up with the character class?
