From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Tue, 10 Jan 2023 10:27:11 +0000
Message-ID: <208983.rc1065600120@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1065587881@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1065587881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1065600120
X-GitHub-Login: pennae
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

probably, but it'll require going from path to string and back again. it can probably be made to work with current nixpkgs, but it feels like that's going to cause trouble somewhere.

fwiw our goal is to *actually* use those MD files as soon as possible, running them through an MD converter that isn't pandoc as part of the manual build. we're not there yet and we're not sure we can extend the current python/mistune script to handle manual chapters too, but there has to be *some*thing out there that can be made to read them. (been looking at rust as well, but haven't spent that much time there yet)
