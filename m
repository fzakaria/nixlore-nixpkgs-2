From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Fri, 12 May 2023 22:27:13 +0000
Message-ID: <230545.rc1192837426@nixpkgs.nixlore.dev>
In-Reply-To: <230545.rc1189673140@nixpkgs.nixlore.dev>
References: <230545@nixpkgs.nixlore.dev> <230545.rc1189673140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545#discussion_r1192837426
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt5-stubs/default.nix b/pkgs/development/python-modules/pyqt5-stubs/default.nix
> @@ -0,0 +1,77 @@
> +{ python }:
> +
> +let
> +  python' = python.override {

You're right. This will probably lead to collisions if someone mixed python3Packages.pyqt5-stubs with a pyqt5 from another dependency. I will move pyqt5-stubs into the (to be created in a new PR) package for nitrokey-app2, so that it doesn't pollute python3Packages.
