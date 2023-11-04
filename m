From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: add option to change optimization level, update homepage, cleanup
Date: Sat, 04 Nov 2023 02:10:08 +0000
Message-ID: <240216.rc1382317696@nixpkgs.nixlore.dev>
In-Reply-To: <240216.patch.904e7ce05b23@nixpkgs.nixlore.dev>
References: <240216@nixpkgs.nixlore.dev> <240216.patch.904e7ce05b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240216#discussion_r1382317696
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -195,10 +199,11 @@ in with passthru; stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
> -    homepage = "http://pypy.org/";
> +    homepage = "https://www.pypy.org/";
>      description = "Fast, compliant alternative implementation of the Python language (${pythonVersion})";
>      license = licenses.mit;
>      platforms = [ "aarch64-linux" "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
> +    broken = optimizationLevel == 0; # generates invalid code

If `optimizationLevel` is `"0"`, which seems supported based on the above test for membership in `[ "0" "1" "2" "3"]`, this test should presumably catch it, but `"0" != 0`.
