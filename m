From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Sun, 13 Mar 2022 04:42:14 +0000
Message-ID: <161342.rc825387302@nixpkgs.nixlore.dev>
In-Reply-To: <161342.rc825384969@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.rc825384969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r825387302
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +  srcs = [
> +    (fetchurl {
> +      url = "https://cdn.mysql.com//Downloads/MySQL-Shell/mysql-shell-${version}-src.tar.gz";
> +      sha256 = "sha256-xm2sepVgI0MPs25vu+BcRQeksaVhHcQlymreN1myu6c=";
> +    })
> +    (fetchurl {
> +      url = "https://dev.mysql.com/get/Downloads/MySQL-8.0/mysql-${version}.tar.gz";

No. MySQL Shell needs `mysqlclient` and `mysqlxclient`. There are some tedious rules in MySQL Shell's build scripts which make it hard to use the libraries from `mysql80` package. As far as I can tell.
