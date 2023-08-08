From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Tue, 08 Aug 2023 15:24:43 +0000
Message-ID: <246386.rc1287288009@nixpkgs.nixlore.dev>
In-Reply-To: <246386.patch.34ee0260ec2e@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev> <246386.patch.34ee0260ec2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#discussion_r1287288009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -572,5 +572,6 @@ in with passthru; stdenv.mkDerivation {
>      license = licenses.psfl;
>      platforms = platforms.linux ++ platforms.darwin;
>      maintainers = with maintainers; [ fridh ];
> +    mainProgram = "python3";

This is not quite correct, fix in #247955
