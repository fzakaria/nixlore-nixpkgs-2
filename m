From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] timescaledb: add patch for CVE-2023-25149
Date: Tue, 11 Apr 2023 17:59:04 +0000
Message-ID: <224816.rc1163158417@nixpkgs.nixlore.dev>
In-Reply-To: <224816.patch.cec89d1a26b7@nixpkgs.nixlore.dev>
References: <224816@nixpkgs.nixlore.dev> <224816.patch.cec89d1a26b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224816#discussion_r1163158417
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -20,6 +20,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2023-25149.patch";
> +      url = "https://github.com/timescale/timescaledb/commit/789bb26dfbf1aaf85163e5ddfc70fa6dae0894fb.patch";
> +      excludes = [
> +        "CHANGELOG.md"
> +        # 2.8.1 doesn't yet have any SPI calls in this file to protect. a cursory

It looks like it was first added in 2.9.0.

https://github.com/timescale/timescaledb/commit/c54cf3ea56de9e05852ea54f90c55c5a221fa1bb
