From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-icon-theme: remove darwin from platforms
Date: Sun, 14 Nov 2021 21:56:05 +0000
Message-ID: <145997.rc748915537@nixpkgs.nixlore.dev>
In-Reply-To: <145997.patch.a29eede9b6ce@nixpkgs.nixlore.dev>
References: <145997@nixpkgs.nixlore.dev> <145997.patch.a29eede9b6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145997#discussion_r748915537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tela-icon-theme/default.nix b/pkgs/data/icons/tela-icon-theme/default.nix
> @@ -36,7 +36,8 @@ stdenvNoCC.mkDerivation rec {
>      description = "A flat colorful Design icon theme";
>      homepage = "https://github.com/vinceliuice/tela-icon-theme";
>      license = licenses.gpl3Only;
> -    platforms = platforms.unix;
> +    # darwin systems use case-insensitive filesystems that cause hash mismatches
> +    platforms = subtractLists platforms.darwin platforms.unix;

I think it would have been easier to set platforms to linux only.
