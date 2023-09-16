From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deterministic-uname: fix default output
Date: Sat, 16 Sep 2023 21:08:51 +0000
Message-ID: <235473.rc1328009555@nixpkgs.nixlore.dev>
In-Reply-To: <235473.rc1213741855@nixpkgs.nixlore.dev>
References: <235473@nixpkgs.nixlore.dev> <235473.rc1213741855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235473#discussion_r1328009555
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deterministic-uname/deterministic-uname.sh b/pkgs/build-support/deterministic-uname/deterministic-uname.sh
> @@ -55,7 +55,7 @@ else
>  fi
>  
>  # With no OPTION, same as -s.
> -if [[ $# -eq 0 ]]; then
> +if [[ "$1" = "--" ]]; then

moved it above getopts
