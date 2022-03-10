From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] layan-kde: init at 2022-02-13
Date: Thu, 10 Mar 2022 13:55:34 +0000
Message-ID: <163444.rc823742561@nixpkgs.nixlore.dev>
In-Reply-To: <163444.patch.568cd1bf7b3e@nixpkgs.nixlore.dev>
References: <163444@nixpkgs.nixlore.dev> <163444.patch.568cd1bf7b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163444#discussion_r823742561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/layan-kde/default.nix b/pkgs/data/themes/layan-kde/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    patchShebangs install.sh
> +
> +    substituteInPlace install.sh \
> +      --replace '$HOME/.local' $out \
> +      --replace '$HOME/.config' $out/share

Normally that would be put into postPatch to separate the steps a bit.
