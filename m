From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Tue, 10 Jan 2023 10:16:28 +0000
Message-ID: <208983.rc1065587881@nixpkgs.nixlore.dev>
In-Reply-To: <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1065587881
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -226,6 +226,7 @@ let
>  
>  in {
>    meta.maintainers = with maintainers; [ dotlambda ];
> +  # Don't edit the docbook xml directly, edit the md and generate it using md-to-db.sh
>    meta.doc = ./borgbackup.xml;

Can't we just set `meta.doc = ./borgbackup.md;` and fix up the extension automatically? In other words `meta.doc` should point to the "authoritative" documentation source, not the final one.
