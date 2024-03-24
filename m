From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anylogic-ple: init at 8.8.6
Date: Sun, 24 Mar 2024 07:37:06 +0000
Message-ID: <224169.rc1536758686@nixpkgs.nixlore.dev>
In-Reply-To: <224169.rc1163836796@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev> <224169.rc1163836796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169#discussion_r1536758686
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +    nativeBuildInputs = [copyDesktopItems gnutar];
> +    buildInputs = [steam-run];
> +
> +    unpackPhase = ":";
> +    installPhase = ''
> +      runHook preInstall
> +      tail -n +374 $src > anylogic_extracted.tgz

That is what the official installer does, as well as what is done in aur
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=anylogic-ple
Any better suggestion?
![image](https://github.com/NixOS/nixpkgs/assets/10415894/8e59bb3d-2af5-4b72-9df8-b4b0ffce0b43)
