From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.1
Date: Sun, 27 Mar 2022 09:59:52 +0000
Message-ID: <161115.rc835882150@nixpkgs.nixlore.dev>
In-Reply-To: <161115.patch.3cc426eb9ea5@nixpkgs.nixlore.dev>
References: <161115@nixpkgs.nixlore.dev> <161115.patch.3cc426eb9ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161115#discussion_r835882150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
> @@ -1,40 +1,83 @@
> [...]
> +    "--sysconfdir=/etc"
> +    "--localstatedir=/var"
> +    "-Dmakepkg-template-dir=${placeholder "out"}/share/makepkg-template"
> +    "-Dscriptlet-shell=${runtimeShell}"
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --bash scripts/pacman --zsh scripts/_pacman

```suggestion
    installShellCompletion --cmd pacman \
      --bash scripts/pacman \
      --zsh scripts/_pacman
```
