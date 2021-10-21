From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cramfsswap: fix parallel build failure
Date: Thu, 21 Oct 2021 16:16:00 +0000
Message-ID: <142478.rc733839383@nixpkgs.nixlore.dev>
In-Reply-To: <142478.patch.22eeb60d7d74@nixpkgs.nixlore.dev>
References: <142478@nixpkgs.nixlore.dev> <142478.patch.22eeb60d7d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142478#discussion_r733839383
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cramfsswap/default.nix b/pkgs/os-specific/linux/cramfsswap/default.nix
> @@ -8,6 +8,7 @@ stdenv.mkDerivation rec {
>      url = "mirror://debian/pool/main/c/cramfsswap/${pname}_${version}.tar.xz";
>      sha256 = "10mj45zx71inaa3l1d81g64f7yn1xcprvq4v4yzpdwbxqmqaikw1";
>    };
> +  patches = [ ./parallel-make.patch ];

```suggestion
  #  https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=996964
  patches = [ ./parallel-make.patch ];
```
this way if someone searches all the `patches =` the link to the report will be visible
