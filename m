From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Tue, 10 Jan 2023 11:19:28 +0000
Message-ID: <208983.rc1065653763@nixpkgs.nixlore.dev>
In-Reply-To: <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1065653763
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/md-to-db.sh b/nixos/doc/manual/md-to-db.sh
> @@ -50,3 +50,18 @@ for mf in ${MD_FILES[*]}; do
> [...]
>  popd
> +
> +# now handle module chapters. we'll need extra checks to ensure that we don't process
> +# markdown files we're not interested in, so we'll require an x.nix file for ever x.md
> +# that we'll convert to xml.
> +pushd "$DIR/../../modules"
> +
> +mapfile -t MD_FILES < <(find . -type f -regex '.*\.md$')

Maybe we could instead evaluate `map (x: x.value) config.meta.doc` in a dummy nixos configuration¹ to get the list of XML files that need to be generated?

1: not sure how to avoid the `boot.loader`/`fileSystems` annoyance, maybe @roberth knows?
