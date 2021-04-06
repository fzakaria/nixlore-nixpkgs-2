From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Tue, 06 Apr 2021 00:58:08 +0000
Message-ID: <105195.rc607418110@nixpkgs.nixlore.dev>
In-Reply-To: <105195.rc531826072@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.rc531826072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r607418110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib/eddie-ui
> +    cp repository/linux_arch/bundle/eddie-ui/usr/bin/eddie-ui $out/bin/eddie-ui
> +    substituteInPlace $out/bin/eddie-ui --replace '/usr/' $out/
> +    chmod +x $out/bin/eddie-ui

makeWrapper has an ``--add-flags`` option which can do that.
