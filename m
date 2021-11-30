From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.1.4 -> 9.2.0
Date: Tue, 30 Nov 2021 09:23:25 +0000
Message-ID: <147845.rc759080409@nixpkgs.nixlore.dev>
In-Reply-To: <147845.patch.9608b99aa4e4@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev> <147845.patch.9608b99aa4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845#discussion_r759080409
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -84,9 +117,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $iconSizeDir
>      ln -s $out/share/postman/resources/app/assets/icon.png $iconRootDir/postman.png
>      ln -s $out/share/postman/resources/app/assets/icon.png $iconSizeDir/postman.png
> -  '';
>  
> -  postFixup = ''

That was not what I meant.
1. Split the two phases again.
2. Add the following to `installPhase`:
```nix
installPhase = ''
  runHook preInstall
  ....
  runHook postInstall
'';
```
