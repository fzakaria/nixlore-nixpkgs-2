From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: fix error when no channel installed
Date: Mon, 30 Jan 2023 13:36:12 +0000
Message-ID: <210864.rc1090634401@nixpkgs.nixlore.dev>
In-Reply-To: <210864.patch.ffe90311294a@nixpkgs.nixlore.dev>
References: <210864@nixpkgs.nixlore.dev> <210864.patch.ffe90311294a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210864#discussion_r1090634401
X-GitHub-Login: NickCao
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

The nix3 cli is only available in nix 2.4+, and is guarded by experimental flags. There should be a version check and the relavent flags should be set.
