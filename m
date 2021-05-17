From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Mon, 17 May 2021 09:09:41 +0000
Message-ID: <107728.rc633361394@nixpkgs.nixlore.dev>
In-Reply-To: <107728.patch.b922fa959b06@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev> <107728.patch.b922fa959b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#discussion_r633361394
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -239,7 +239,8 @@ in
>          # https://wiki.archlinux.org/index.php/fstab#Filepath_spaces
>          escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\040" "\\011" ] string;
>          swapOptions = sw: "defaults"
> -          + optionalString (sw.priority != null) ",pri=${toString sw.priority}";
> +          + optionalString (sw.priority != null) ",pri=${toString sw.priority}"
> +          + optionalString (sw.discardPolicy != null) ",discard${optionalString (sw.discardPolicy != "both") "=${toString sw.discardPolicy}"}";

```suggestion
        swapOptions = sw: concatStringsSep "," (
          [ "defaults" ]
          ++ optional (sw.priority != null) "pri=${toString sw.priority}"
          ++ optional (sw.discardPolicy != null) "discard${optionalString (sw.discardPolicy != "both") "=${toString sw.discardPolicy}"}"
        );
```
With more elements, I think it's more readable to build a list than using nested conditional strings with "," included.
