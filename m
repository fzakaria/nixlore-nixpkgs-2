From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [rose-pine-gtk] unstable-2021-02-22 -> unstable-2022-09-01 (new variants)
Date: Sun, 22 Jan 2023 13:51:27 +0000
Message-ID: <208903.rc1083457534@nixpkgs.nixlore.dev>
In-Reply-To: <208903.patch.fc0c3f538258@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev> <208903.patch.fc0c3f538258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903#discussion_r1083457534
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/rose-pine/default.nix b/pkgs/data/icons/rose-pine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/icons
> +    mv icons/rose-pine-icons $out/share/icons/rose-pine
> +    mv icons/rose-pine-dawn-icons $out/share/icons/rose-pine-dawn
> +    mv icons/rose-pine-moon-icons $out/share/icons/rose-pine-moon
> +

```suggestion

    for theme in $out/share/icons/*; do
      gtk-update-icon-cache $theme
    done

```
Creates the icon caches.
