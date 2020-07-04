From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chocolate-doom: fixed CVE-2020-14983
Date: Sat, 04 Jul 2020 06:15:19 +0000
Message-ID: <92235.rc449744395@nixpkgs.nixlore.dev>
In-Reply-To: <92235.patch.9d94966c4c88@nixpkgs.nixlore.dev>
References: <92235@nixpkgs.nixlore.dev> <92235.patch.9d94966c4c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92235#discussion_r449744395
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chocolate-doom/default.nix b/pkgs/games/chocolate-doom/default.nix
> @@ -11,12 +11,15 @@ stdenv.mkDerivation rec {
>      sha256 = "0ajzb767wyj8vzhjpsmgslw42b0155ji4alk26shxl7k5ijbzn0j";
>    };
>  
> +  patches = [ ./CVE-2020-14983.patch ];

After #92130 only the `ticdup` patch should be necessary (is that also a CVE?). Please use `fetchpatch` to get it from the upstream repository:

https://github.com/chocolate-doom/chocolate-doom/commit/54fb12eeaa7d527defbe65e7e00e37d5feb7c597.diff
