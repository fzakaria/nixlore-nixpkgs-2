From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifdef: 2.6 -> 2.12
Date: Sun, 31 Jan 2021 10:59:20 +0000
Message-ID: <111275.rc567407912@nixpkgs.nixlore.dev>
In-Reply-To: <111275.rc567261566@nixpkgs.nixlore.dev>
References: <111275@nixpkgs.nixlore.dev> <111275.rc567261566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111275#discussion_r567407912
X-GitHub-Login: orivej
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

I can do that. However, was there ever written a rationale for changing name to pname+version (when version is not actually needed separately from pname)? If so, you could have linked to it instead of suggesting specific changes. Especially if it was in Nixpkgs manual. (Currently it says to split name for convenience, but it is not convenient in case of unifdef.) I could argue both for and against using name: the argument for would be about the elegance of Eelco's original design when it perfectly fits unifdef and most projects on sourceforge, the argument against would be about consistency with many cases that do not fit with the name, especially most git projects.
