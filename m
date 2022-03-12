From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Sat, 12 Mar 2022 16:30:07 +0000
Message-ID: <158419.rc825322121@nixpkgs.nixlore.dev>
In-Reply-To: <158419.patch.7a9b09b2a5ee@nixpkgs.nixlore.dev>
References: <158419@nixpkgs.nixlore.dev> <158419.patch.7a9b09b2a5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419#discussion_r825322121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -12,7 +12,12 @@ stdenv.mkDerivation rec {
> [...]
>    NIX_CFLAGS_COMPILE = "-Wno-error";
> -  patches = [ ./build-shared.patch ];
> +  patches = [ ./build-shared.patch
> +              (fetchpatch {
> +                # https://github.com/nodejs/http-parser/pull/510
> +                url = "https://github.com/nodejs/http-parser/commit/4f15b7d510dc7c6361a26a7c6d2f7c3a17f8d878.patch";
> +                sha256 = "sha256-rZZMJeow3V1fTnjadRaRa+xTq3pdhZn/eJ4xjxEDoU4=";
> +              })];

```suggestion
  patches = [
    ./build-shared.patch
    # https://github.com/nodejs/http-parser/issues/507
    (fetchpatch {
      url = "https://github.com/nodejs/http-parser/commit/4f15b7d510dc7c6361a26a7c6d2f7c3a17f8d878.patch";
      sha256 = "sha256-rZZMJeow3V1fTnjadRaRa+xTq3pdhZn/eJ4xjxEDoU4=";
      })
    ];
```

PR is broken and shows no changes
