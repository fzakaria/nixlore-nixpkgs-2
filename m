From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thiefmd: init at 0.2.4
Date: Tue, 26 Oct 2021 07:14:25 +0000
Message-ID: <142806.rc736218834@nixpkgs.nixlore.dev>
In-Reply-To: <142806.patch.03023512770f@nixpkgs.nixlore.dev>
References: <142806@nixpkgs.nixlore.dev> <142806.patch.03023512770f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142806#discussion_r736218834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thiefmd/default.nix b/pkgs/applications/editors/thiefmd/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  postInstall = ''
> +    mv $out/share/applications/com.github.kmwallio.thiefmd.desktop \
> +      $out/share/applications/thiefmd.desktop
> +    substituteInPlace $out/share/applications/thiefmd.desktop --replace 'Exec=com.github.kmwallio.' Exec=$out/bin/

Normally we do a new line before the --replace.
