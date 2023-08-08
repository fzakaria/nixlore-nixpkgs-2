From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Tue, 08 Aug 2023 16:23:52 +0000
Message-ID: <246386.rc1287372528@nixpkgs.nixlore.dev>
In-Reply-To: <246386.rc1287288009@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev> <246386.rc1287288009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#discussion_r1287372528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -572,5 +572,6 @@ in with passthru; stdenv.mkDerivation {
>      license = licenses.psfl;
>      platforms = platforms.linux ++ platforms.darwin;
>      maintainers = with maintainers; [ fridh ];
> +    mainProgram = "python3";

It preserved the prior behavior of `lib.getExe` on python, by virtue of being equal to the `pname` value (except for `python3Minimal`, where `"python3"` is a fix).

I have no opinion on what the `mainProgram` for the python interpreters should be.
