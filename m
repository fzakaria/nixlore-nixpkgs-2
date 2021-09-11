From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocl-icd: update platforms, remove outdated postPatch
Date: Sat, 11 Sep 2021 21:30:25 +0000
Message-ID: <137342.rc706678262@nixpkgs.nixlore.dev>
In-Reply-To: <137342.rc706646736@nixpkgs.nixlore.dev>
References: <137342@nixpkgs.nixlore.dev> <137342.rc706646736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137342#discussion_r706678262
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -1,26 +1,24 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://forge.imag.fr/frs/download.php/810/${pname}-${version}.tar.gz";
> -    sha256 = "0f14gpa13sdm0kzqv5yycp4pschbmi6n5fj7wl4ilspzsrqcgqr2";
> +  src = fetchFromGitHub {
> +    owner = "OCL-dev";
> +    repo = "ocl-icd";
> +    rev = "1165deedb2ae741cd76e60986f7c2cb5023059d9";

While we are at it, I would much prefer a simple `let` binding for this rather than a recursive attrs which, in my opinion, should only be used where a `let` binding doesn't solve the problem (we have enough recursion bloating eval times as it is :sweat:).

That said, it's not a major blocker, more of a nitpick.
