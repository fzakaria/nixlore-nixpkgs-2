From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: fix desktop items installation
Date: Fri, 20 May 2022 21:28:11 +0000
Message-ID: <173744.rc878555326@nixpkgs.nixlore.dev>
In-Reply-To: <173744.patch.6e4d7883fdbf@nixpkgs.nixlore.dev>
References: <173744@nixpkgs.nixlore.dev> <173744.patch.6e4d7883fdbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173744#discussion_r878555326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/domination/default.nix b/pkgs/games/domination/default.nix
> @@ -41,14 +42,23 @@ in stdenv.mkDerivation {
> [...]
>      cd swingUI
>      ant
> +    runHook postBuild
>    '';
>  
> +  desktopItems = [
> +    desktopItem
> +    editorDesktopItem

Lets inline this
