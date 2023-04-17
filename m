From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.10.14
Date: Mon, 17 Apr 2023 10:08:02 +0000
Message-ID: <226518.rc1168467495@nixpkgs.nixlore.dev>
In-Reply-To: <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
References: <226518@nixpkgs.nixlore.dev> <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226518#discussion_r1168467495
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn-ui/default.nix b/pkgs/tools/networking/ivpn-ui/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    mkdir -p .cache/electron
> +    ln -sf ${electron.src} .cache/electron/electron-v$(jq -r '.devDependencies.electron' package.json)-linux-x64.zip
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/opt/ivpn-ui $out/share/applications $out/usr/share/pixmaps

```suggestion
    mkdir -p $out/bin $out/opt/ivpn-ui $out/share/applications $out/share/icons/hicolor/scalable/apps
```
