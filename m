From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Tue, 10 Jan 2023 11:25:12 +0000
Message-ID: <208983.rc1065661079@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1065653763@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1065653763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1065661079
X-GitHub-Login: pennae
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

we could, but this is a lot faster. but as previously mentioned we also intend to get rid of this part as soon as we can manage. in that light it doesn't seem all that useful to optimize here. (it's already very unlikely that we'll accidentally convert an md file to xml that we shouldn't due to the naming convention imposed here)

> 1: not sure how to avoid the boot.loader/fileSystems annoyance

fwiw `{ boot.isContainer = true; }` is a sufficient config for this since we'd only need module metas.
