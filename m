From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Thu, 05 Jan 2023 02:01:51 +0000
Message-ID: <208983.rc1062039055@nixpkgs.nixlore.dev>
In-Reply-To: <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1062039055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
> @@ -66,6 +66,8 @@ in
>  
>    meta = {
>      maintainers = with lib.maintainers; [ ericsagnes ];
> +    # Don't edit the docbook xml directly, edit the md and generate it:
> +    # `pandoc default.md -t docbook --top-level-division=chapter --extract-media=media -f markdown-smart --lua-filter ../../../../doc/build-aux/pandoc-filters/myst-reader/roles.lua --lua-filter ../../../../doc/build-aux/pandoc-filters/docbook-writer/rst-roles.lua > default.xml`

Maybe we could update `nixos/doc/manual/md-to-db.sh` to support it and have single command for all pages.
