From: "peng1999" <peng1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: fix error when no channel installed
Date: Tue, 31 Jan 2023 10:03:50 +0000
Message-ID: <210864.rc1091705132@nixpkgs.nixlore.dev>
In-Reply-To: <210864.rc1090634401@nixpkgs.nixlore.dev>
References: <210864@nixpkgs.nixlore.dev> <210864.rc1090634401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210864#discussion_r1091705132
X-GitHub-Login: peng1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/info/info.sh b/pkgs/tools/nix/info/info.sh
> @@ -69,8 +69,14 @@ nixev() {
>      nix-instantiate --eval --strict -E "$1"
>  }
>  
> +# use `nix eval` command
> +nixev2() {
> +    nix eval --raw "$1"

Change has made according to @figsoda 's comment. There is no need to use experimental command now.
