From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpeditor: init at 6.10.1
Date: Fri, 03 Dec 2021 03:43:26 +0000
Message-ID: <148304.rc761627387@nixpkgs.nixlore.dev>
In-Reply-To: <148304.rc761577918@nixpkgs.nixlore.dev>
References: <148304@nixpkgs.nixlore.dev> <148304.rc761577918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148304#discussion_r761627387
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cpeditor/default.nix b/pkgs/applications/editors/cpeditor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja pkg-config qt5.wrapQtAppsHook ];
> +  buildInputs = [ qt5.qtbase qt5.qttools python3 ];
> +
> +  preConfigure = ''
> +    sed 's,/bin/bash,${stdenv.shell},' -i src/Core/Runner.cpp

Should also be `runtimeShell` instead of stdenv.shell
