From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idris2: fix build on MacOS
Date: Sun, 07 Jun 2020 15:28:29 +0000
Message-ID: <89548.rc436374697@nixpkgs.nixlore.dev>
In-Reply-To: <89548.patch.189b0473c638@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev> <89548.patch.189b0473c638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548#discussion_r436374697
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -39,6 +42,7 @@ stdenv.mkDerivation rec {
>      homepage = https://github.com/idris-lang/Idris2;
>      license = stdenv.lib.licenses.bsd3;
>      maintainers = with stdenv.lib.maintainers; [ wchresta ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];

Could this be a more specific class, like:
```suggestion
    platforms = stdenv.lib.platforms.unix;
```
or, maybe,
```suggestion
    inherit (chez.meta) platforms;
```
