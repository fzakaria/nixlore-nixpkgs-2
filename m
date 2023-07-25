From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Tue, 25 Jul 2023 09:52:51 +0000
Message-ID: <241717.rc1273291597@nixpkgs.nixlore.dev>
In-Reply-To: <241717@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1273291597
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/development/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,312 @@
> [...]
> +    gdb
> +    xvfb-run
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  qmakeFlags = [
> +    # docs require Qt's qdoc, which we don't have(?)

clang-based c++ parser for qdoc and lupdate is disable by default,  https://github.com/NixOS/nixpkgs/issues/239487
Use `qttools.override { withClang = true; }`  to get it
