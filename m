From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.postgres: move the generated statement at the top of the file
Date: Mon, 11 Sep 2023 15:25:26 +0000
Message-ID: <249792.rc1321723295@nixpkgs.nixlore.dev>
In-Reply-To: <249792.rc1321434245@nixpkgs.nixlore.dev>
References: <249792@nixpkgs.nixlore.dev> <249792.rc1321434245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249792#discussion_r1321723295
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -106,6 +106,7 @@ in
>        identMap = mkOption {
>          type = types.lines;
>          default = "";
> +        example = "restya-board-users restya-board restya_board";

It's a one-liner you can also copy-paste, no? Also, I think it's less open to interpretation because it exactly specifies what's needed at which position (even though escapes in SQL are needed, db names with dashes exist and now I have to guess what `restya-board` and `restya_board` are supposed to be or to find out - well - look at the description which is what you need to do already?).

I think I still stand with my previous point, I don't see any benefit, but rather the opposite.
