From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin packages: Get ready for cross
Date: Tue, 11 May 2021 04:05:48 +0000
Message-ID: <122527.rc629830979@nixpkgs.nixlore.dev>
In-Reply-To: <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
References: <122527@nixpkgs.nixlore.dev> <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122527#discussion_r629830979
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix
> @@ -1,13 +1,14 @@
> [...]
>    prePatch = ''
>      substituteInPlace Makefile \
>        --replace /usr/lib /lib \
>        --replace /usr/local/lib /lib \
>        --replace /usr/bin "" \
>        --replace /bin/ "" \
> -      --replace "CC = " "CC = cc #" \
> +      --replace "CC = " "CC = ${stdenv.cc.targetPrefix or ""}cc #" \

```suggestion
      --replace "CC = " "#" \
```
