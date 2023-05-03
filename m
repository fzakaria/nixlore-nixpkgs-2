From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 4.12 -> 5.1
Date: Wed, 03 May 2023 16:16:42 +0000
Message-ID: <229638.rc1183915461@nixpkgs.nixlore.dev>
In-Reply-To: <229638.rc1183721741@nixpkgs.nixlore.dev>
References: <229638@nixpkgs.nixlore.dev> <229638.rc1183721741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229638#discussion_r1183915461
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -119,11 +92,10 @@ stdenv.mkDerivation rec {
>    # and error based on failing tests.
>    doCheck = true;
>    preCheck = ''
> -    make \
> +    make --jobs=$NIX_BUILD_CORES \

Good idea, I looked into this and

- It should be `enableParallelChecking` instead, right?
- `enableParallelChecking` seems to default to false.
- According to [upstream docs](https://wiki.gnucash.org/wiki/Testing), we should build `check` instead of `test`, and we should be able to remove the entire `preCheck` list.
- Not sure why it's selecting `test` over `check`, [`setup.sh`](https://github.com/NixOS/nixpkgs/blob/d6b6b5f94f4dfe2e24583bdc2235b493afdc0095/pkgs/stdenv/generic/setup.sh#L1325-L1328) seems to prioritize `check` over `test`.

Anyway, these are the changes before squashing: https://github.com/nevivurn/nixpkgs/commit/8d46780c6b59c7009aa0506fcf1a9f26a2099180
