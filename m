From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: install manuals
Date: Wed, 02 Jun 2021 08:07:55 +0000
Message-ID: <125333.rc643750601@nixpkgs.nixlore.dev>
In-Reply-To: <125333.patch.f42a1d9df5a4@nixpkgs.nixlore.dev>
References: <125333@nixpkgs.nixlore.dev> <125333.patch.f42a1d9df5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125333#discussion_r643750601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -63,6 +63,12 @@ buildPythonApplication rec {
>      pytest
>    '';
>  
> +  postInstall = ''
> +    install -Dm 0644 docs/man/pantalaimon.5 $out/share/man/man5/pantalaimon.5
> +    install -Dm 0644 docs/man/pantalaimon.8 $out/share/man/man8/pantalaimon.8
> +    install -Dm 0644 docs/man/panctl.1 $out/share/man/man1/panctl.1

Please use installManPage.
