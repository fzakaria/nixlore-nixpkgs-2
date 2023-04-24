From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.10.14
Date: Mon, 24 Apr 2023 08:44:53 +0000
Message-ID: <226518.rc1174970246@nixpkgs.nixlore.dev>
In-Reply-To: <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
References: <226518@nixpkgs.nixlore.dev> <226518.patch.0683c927678c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226518#discussion_r1174970246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn-ui/default.nix b/pkgs/tools/networking/ivpn-ui/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    mkdir -p $out/bin $out/opt/ivpn-ui $out/share/{applications,/icons/hicolor/scalable/apps}
> +
> +    pushd dist_electron/linux-unpacked
> +    cp -r locales resources $out/opt/ivpn-ui
> +    cp ivpn-ui $out/bin
> +    popd
> +
> +    cp ${desktopItem}/share/applications/* $out/share/applications

Please use copyDesktopItems
