From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koreader: 2022.08 -> 2023.04
Date: Thu, 11 May 2023 18:21:29 +0000
Message-ID: <230938.rc1191541647@nixpkgs.nixlore.dev>
In-Reply-To: <230938.rc1190243716@nixpkgs.nixlore.dev>
References: <230938@nixpkgs.nixlore.dev> <230938.rc1190243716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230938#discussion_r1191541647
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -1,24 +1,33 @@
> [...]
>    src = fetchurl {
>      url =
>        "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
> -    sha256 = "sha256-+JBJNJTAnC5gpuo8cehfe/3YwGIW5iFA8bZ8nfz9qsk=";
> +    sha256 = "sha256-tRUeRB1+UcWT49dchN0YDvd0L5n1YRdtMSFc8yy6m5o=";
> +  };
> +
> +  src_repo = fetchFromGitHub {

their build system is a shell script that calls a Makefile that calls cmake that fetches more than a dozen git repos during build: if it's possible, it's very hard.
