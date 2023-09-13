From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.postgres: move the generated statement at the top of the file
Date: Wed, 13 Sep 2023 18:25:58 +0000
Message-ID: <249792.rc1324910417@nixpkgs.nixlore.dev>
In-Reply-To: <249792.rc1321434245@nixpkgs.nixlore.dev>
References: <249792@nixpkgs.nixlore.dev> <249792.rc1321434245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249792#discussion_r1324910417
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

> What I like about the "example" field is that I know I can copy/paste it and the format will be correct (while in description, it's mixed with other things so there is a doubt about what to copy paste).

While I personally can't relate at all, I think you have a point: when "scanning" `configuration.nix(5)`, people probably train themselves to look at the examples and defaults primarily, so adding such a value would be fine for me.

It should be as generic as the description though, your current example is mostly confusing IMHO (especially if you have no idea what restya is - that's what I stumbled upon initially and system user / dbname cannot be distinguished at all there).

>  https://www.postgresql.org/docs/current/auth-username-maps.html .

Sounds reasonable :+1:
