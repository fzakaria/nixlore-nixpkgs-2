From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbang: 0.82.1 -> 0.92.2
Date: Fri, 25 Mar 2022 13:56:32 +0000
Message-ID: <165751.rc835294627@nixpkgs.nixlore.dev>
In-Reply-To: <165751.rc835274484@nixpkgs.nixlore.dev>
References: <165751@nixpkgs.nixlore.dev> <165751.rc835274484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165751#discussion_r835294627
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jbang/default.nix b/pkgs/development/tools/jbang/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>      rm bin/jbang.{cmd,ps1}
> -    rmdir tmp
> +    rm -rf tmp

It's being defensive. Why risk breaking a perfectly reasonable override? If I wanted an older version I'd have to copy the whole `installPhase` from the base derivation (just like I have to no if I want a new version), and that seems like unnecessary toil.
