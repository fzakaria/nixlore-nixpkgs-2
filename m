From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifdef: 2.6 -> 2.12
Date: Sun, 31 Jan 2021 13:28:46 +0000
Message-ID: <111275.rc567426471@nixpkgs.nixlore.dev>
In-Reply-To: <111275.rc567261566@nixpkgs.nixlore.dev>
References: <111275@nixpkgs.nixlore.dev> <111275.rc567261566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111275#discussion_r567426471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unifdef/default.nix b/pkgs/development/tools/misc/unifdef/default.nix
> @@ -1,31 +1,23 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "unifdef-2.6";
> +  name = "unifdef-2.12";
>  
>    src = fetchurl {
> -    url    = "https://github.com/fanf2/unifdef/archive/${name}.tar.gz";
> -    sha256 = "1p5wr5ms9w8kijy9h7qs1mz36dlavdj6ngz2bks588w7a20kcqxj";
> +    url = "https://dotat.at/prog/unifdef/${name}.tar.xz";

Yes, just do it.

I don't know if there is a written rationale. If there is one i will never find it because GitHub search is bad. So I can't link you anything. If you find it somewhere feel free to drop off a link and I will read it.

All new mkDerivation functions must use pname and version even if the name  is used in the download. Old ones should be converted when doing cleanups. This makes updates and treewide changes easier and nixpkgs more uniform by not having edge cases which are avoidable. Same reason why version should not be in a let in or commands in pre and post phases should use multi line strings.
