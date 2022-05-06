From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: Add windows to list of supported platforms
Date: Fri, 06 May 2022 15:24:02 +0000
Message-ID: <171818.rc866936374@nixpkgs.nixlore.dev>
In-Reply-To: <171818.patch.8a704d3e45f2@nixpkgs.nixlore.dev>
References: <171818@nixpkgs.nixlore.dev> <171818.patch.8a704d3e45f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171818#discussion_r866936374
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
>      homepage    = "https://libuv.org/";
>      changelog   = "https://github.com/libuv/libuv/blob/v${version}/ChangeLog";
>      maintainers = with maintainers; [ cstrahan ];
> -    platforms   = with platforms; linux ++ darwin;
> +    platforms   = with platforms; linux ++ darwin ++ windows;

I think we can use
```suggestion
    platforms   = platforms.all;
```
besides that, LGTM
