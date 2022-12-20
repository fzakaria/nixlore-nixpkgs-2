From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kent: restore building version 404
Date: Tue, 20 Dec 2022 14:00:17 +0000
Message-ID: <206991.rc1053348249@nixpkgs.nixlore.dev>
In-Reply-To: <206991.patch.b3dd4ac8abd6@nixpkgs.nixlore.dev>
References: <206991@nixpkgs.nixlore.dev> <206991.patch.b3dd4ac8abd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206991#discussion_r1053348249
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
>  
>      substituteInPlace ./src/hg/sqlEnvTest.sh \
>        --replace "which mysql_config" "${which}/bin/which ${libmysqlclient}/bin/mysql_config"
> +
> +    # https://github.com/ucscGenomeBrowser/kent/pull/54/commits
> +    substituteInPlace ./src/inc/htmshell.h \
> +      --replace "jmp_buf htmlRecover" "extern jmp_buf htmlRecover"

Can you use:

```
(fetchpatch { url = "https://github.com/ucscGenomeBrowser/kent/commit/316e4fd40f53c96850128fd65097a42623d1e736.patch"; sha256 = "..."; })
```

instead in `patches = [];`?
