From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Mon, 17 Jan 2022 10:06:55 +0000
Message-ID: <152163.rc785809713@nixpkgs.nixlore.dev>
In-Reply-To: <152163.rc785477832@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev> <152163.rc785477832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#discussion_r785809713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -1,16 +1,30 @@
> [...]
> +    sha256 = "sha256-Zs2mgEdnsukbeM/cqCX5/a9qCkxuQAYloBrVWVQYR8w=";
>    };
>  
> +  patches = [
> +    ./c-import-order.patch # https://code.blicky.net/yorhel/ncdu/issues/183
> +  ];
> +
> +  XDG_CACHE_HOME="Cache"; # FIXME This should be set in stdenv

That should be done at the program level otherwise the implementation is wrong.
