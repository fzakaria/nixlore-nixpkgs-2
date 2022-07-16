From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.5.0 -> 4.2.1
Date: Sat, 16 Jul 2022 14:45:32 +0000
Message-ID: <179711.rc922687630@nixpkgs.nixlore.dev>
In-Reply-To: <179711.patch.3492b73572c3@nixpkgs.nixlore.dev>
References: <179711@nixpkgs.nixlore.dev> <179711.patch.3492b73572c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179711#discussion_r922687630
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fcppt/default.nix b/pkgs/development/libraries/fcppt/default.nix
> @@ -27,6 +33,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://fcppt.org";
>      license = licenses.boost;
>      maintainers = with maintainers; [ pmiddend ];
> -    platforms = platforms.linux;
> +    platforms = [ "x64_64-linux" "x86_64-windows" ];

it's a typo:
```suggestion
    platforms = [ "x86_64-linux" "x86_64-windows" ];
```

Alternatively you can do `broken = stdenv.targetPlatform.isAarch64; # revise when gcc is >= 10`
