From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 30 May 2021 13:15:10 +0000
Message-ID: <124315.rc642075362@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc642001512@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc642001512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r642075362
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -60,14 +60,17 @@ in rec {
>    gnome40Extensions = mapUuidNames (produceExtensionsList "40");
>  
>    gnomeExtensions = lib.recurseIntoAttrs (
> -    (mapReadableNames (produceExtensionsList "40"))
> -    // (callPackage ./manuallyPackaged.nix {})
> +    (mapReadableNames
> +      (lib.attrValues (gnome40Extensions // (import ./manuallyPackaged.nix {inherit callPackage;})))

Because I forgot to push that part
