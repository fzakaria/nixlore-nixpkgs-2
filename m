From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waycheck: init at 0.1.3
Date: Thu, 28 Sep 2023 19:33:19 +0000
Message-ID: <257821.rc1340588027@nixpkgs.nixlore.dev>
In-Reply-To: <257821.patch.42cdd1507f0e@nixpkgs.nixlore.dev>
References: <257821@nixpkgs.nixlore.dev> <257821.patch.42cdd1507f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257821#discussion_r1340588027
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waycheck/package.nix b/pkgs/by-name/wa/waycheck/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [
> +    glib
> +    wayland
> +    qt6.full
> +  ];
> +
> +  preInstall = ''
> +    substituteInPlace ../scripts/mesonPostInstall.sh --replace "update-desktop-database -q" "update-desktop-database $out/share/applications"

```suggestion
    substituteInPlace ../scripts/mesonPostInstall.sh \
      --replace "update-desktop-database -q" "update-desktop-database $out/share/applications"
```

Looks better with a line break.
