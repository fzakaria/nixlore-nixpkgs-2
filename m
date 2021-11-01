From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] threema-desktop: init at 1.0.3
Date: Mon, 01 Nov 2021 19:48:42 +0000
Message-ID: <143194.rc740484490@nixpkgs.nixlore.dev>
In-Reply-To: <143194.patch.566265f6e67f@nixpkgs.nixlore.dev>
References: <143194@nixpkgs.nixlore.dev> <143194.patch.566265f6e67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143194#discussion_r740484490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    mv $out/share/applications/threema.desktop $out/share/applications/threema-desktop.desktop
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/threema \
> +      --add-flags $out/lib/threema/resources/app.asar

```suggestion
    makeWrapper ${electron}/bin/electron $out/bin/threema \
      --add-flags $out/lib/threema/resources/app.asar
```
