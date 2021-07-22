From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at version 41.7.0.19440
Date: Thu, 22 Jul 2021 00:36:58 +0000
Message-ID: <129851.rc674431204@nixpkgs.nixlore.dev>
In-Reply-To: <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
References: <129851@nixpkgs.nixlore.dev> <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129851#discussion_r674431204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out"
> +    cp -r opt "$out"
> +    mkdir "$out/bin"
> +    ln -s "$out/opt/Webex/bin/${binaryName}" "$out/bin/${pname}"
> +    mkdir "$out/share"
> +    ln -s "${desktopItem}/share/applications" $out/share/
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"

```suggestion
    mkdir -p $out/bin $out/share $out/share/icons/hicolor/scalable/apps
    cp -r opt "$out"
    ln -s "$out/opt/Webex/bin/${binaryName}" "$out/bin/${pname}"
    ln -s "${desktopItem}/share/applications" $out/share/
```
