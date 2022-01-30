From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: validate the values of systemd.services.<name>.after
Date: Sun, 30 Jan 2022 16:23:17 +0000
Message-ID: <152372.rc795210112@nixpkgs.nixlore.dev>
In-Reply-To: <152372.rc795208988@nixpkgs.nixlore.dev>
References: <152372@nixpkgs.nixlore.dev> <152372.rc795208988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152372#discussion_r795210112
X-GitHub-Login: symphorien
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

man systemd.unit

>       Valid unit names consist of a "name prefix" and a dot and a suffix specifying the unit
>        type. The "unit prefix" must consist of one or more valid characters (ASCII letters,
>        digits, ":", "-", "_", ".", and "\"). The total length of the unit name including the
>        suffix must not exceed 256 characters. The type suffix must be one of ".service",
>        ".socket", ".device", ".mount", ".automount", ".swap", ".target", ".path", ".timer",
>        ".slice", or ".scope".
> 
>        Units names can be parameterized by a single argument called the "instance name". The unit
>        is then constructed based on a "template file" which serves as the definition of multiple
>        services or other units. A template unit must have a single "@" at the end of the name
>        (right before the type suffix). The name of the full unit is formed by inserting the
>        instance name between "@" and the unit type suffix. In the unit file itself, the instance
>        parameter may be referred to using "%i" and other specifiers, see below.
>
