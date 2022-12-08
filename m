From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: 105.0.1-1486-g8581792 -> 106.0
Date: Thu, 08 Dec 2022 23:08:04 +0000
Message-ID: <205214.rc1043906920@nixpkgs.nixlore.dev>
In-Reply-To: <205214.patch.cde03e66796b@nixpkgs.nixlore.dev>
References: <205214@nixpkgs.nixlore.dev> <205214.patch.cde03e66796b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205214#discussion_r1043906920
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -1,63 +1,51 @@
> [...]
> -    owner = "spring";
> -    repo = pname;
> -    inherit rev;
> -    sha256 = "05lvd8grqmv7vl8rrx02rhl0qhmm58dyi6s78b64j3fkia4sfj1r";
> -    fetchSubmodules = true;
> +  src = fetchurl {
> +    url = "https://springrts.com/dl/buildbot/default/master/${version}/source/spring_${version}_src.tar.gz";
> +    sha256 = "sha256-mSA4ioIv68NMEB72lYnwDb1QOuWr1VHwu4+grAoHlV0=";

Using the releases avoid the costly `fetchSubmodules` usage and also removes the need of generating the version ourselves.
