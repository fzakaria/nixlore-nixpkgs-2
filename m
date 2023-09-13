From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.postgres: move the generated statement at the top of the file
Date: Wed, 13 Sep 2023 08:42:59 +0000
Message-ID: <249792.rc1324182721@nixpkgs.nixlore.dev>
In-Reply-To: <249792.rc1321434245@nixpkgs.nixlore.dev>
References: <249792@nixpkgs.nixlore.dev> <249792.rc1321434245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249792#discussion_r1324182721
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -106,6 +106,7 @@ in
>        identMap = mkOption {
>          type = types.lines;
>          default = "";
> +        example = "restya-board-users restya-board restya_board";

> It's a one-liner you can also copy-paste, no?

I am talking from the point of view of someone who doesn't know postgres, something I like to do and that is possible only thanks to nixos is enable a module and go as far as possible without the official doc, just with `man configuration.nix`. What I like about the "example" field is that I know I can copy/paste it and the format will be correct (while in description, it's mixed with other things so there is a doubt about what to copy paste). From that point even duplicating the example makes sense (though postgresql is one of the moduels for which that didn't work: it's so complex I had to read the official doc xD). Maybe a better example would be
```
map-name system-username database-username
map-name1 system-username1 database-username1
```
?
And I would instead put a link towards the doc in the description 
https://www.postgresql.org/docs/current/auth-username-maps.html . 
What do you think ?
