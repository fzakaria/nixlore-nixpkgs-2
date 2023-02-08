From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuro: init at 9.0.0
Date: Wed, 08 Feb 2023 05:24:00 +0000
Message-ID: <211022.rc1099669538@nixpkgs.nixlore.dev>
In-Reply-To: <211022.patch.76fc5cb1e421@nixpkgs.nixlore.dev>
References: <211022@nixpkgs.nixlore.dev> <211022.patch.76fc5cb1e421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211022#discussion_r1099669538
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kuro/default.nix b/pkgs/applications/misc/kuro/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ln -s "${desktopItem}/share/applications" "$out/share/applications"
> +
> +    # executable wrapper
> +    makeWrapper '${electron}/bin/electron' "$out/bin/${executableName}" \
> +      --argv0 "kuro" \
> +      --add-flags "$out/share/kuro/electron"
> +  '';
> +

```suggestion

    runHook postInstall
  '';
```
