From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-input-config: init at 1.3.3
Date: Sun, 24 Sep 2023 06:03:37 +0000
Message-ID: <257021.rc1335129404@nixpkgs.nixlore.dev>
In-Reply-To: <257021.patch.8fe73fff064e@nixpkgs.nixlore.dev>
References: <257021@nixpkgs.nixlore.dev> <257021.patch.8fe73fff064e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257021#discussion_r1335129404
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-input-config/package.nix b/pkgs/by-name/sw/sway-input-config/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-sZHjx5bmwZIoTDnEJ1/pfdqawk4JUJKA4Zhj2hoXeaQ=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ i3ipc pyside2 ];
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
> +
> +  postFixup = ''
> +    wrapQtApp $out/bin/sway-input-config --prefix QT_PLUGIN_PATH : ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}

I don't really know what I'm doing. Just copy-pasted this from another package.
