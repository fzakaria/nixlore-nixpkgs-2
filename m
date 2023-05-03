From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.10.14
Date: Wed, 03 May 2023 22:14:55 +0000
Message-ID: <226518.rc1184348023@nixpkgs.nixlore.dev>
In-Reply-To: <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
References: <226518@nixpkgs.nixlore.dev> <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226518#discussion_r1184348023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn-ui/default.nix b/pkgs/tools/networking/ivpn-ui/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  # electron-builder attempts to download Electron frow web,
> +  # so we need to provide a zipped version of Electron.
> +  # The version of Electron that we provide may differ from the one
> +  # in the package-lock.json file, but it should not cause any problems.
> +  preBuild = ''
> +    mkdir -p .cache/electron
> +    ln -sf ${electron.src} .cache/electron/electron-v$(jq -r '.devDependencies.electron' package.json)-linux-x64.zip

The path is not cross friendly and the build fails on all other platforms.
