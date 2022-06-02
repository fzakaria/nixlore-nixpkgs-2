From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch-ui: fix events table and notifications
Date: Thu, 02 Jun 2022 16:37:43 +0000
Message-ID: <175954.rc888166169@nixpkgs.nixlore.dev>
In-Reply-To: <175954.patch.c49b3af8b498@nixpkgs.nixlore.dev>
References: <175954@nixpkgs.nixlore.dev> <175954.patch.c49b3af8b498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175954#discussion_r888166169
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
> @@ -33,6 +38,7 @@ python3Packages.buildPythonApplication rec {
>    preBuild = ''
>      make -C ../proto ../ui/opensnitch/ui_pb2.py
>      pyrcc5 -o opensnitch/resources_rc.py opensnitch/res/resources.qrc
> +    sed -i 's/^import ui_pb2/from . import ui_pb2/' opensnitch/ui_pb2*

Maybe adding a comment here that this is already fixed upstream and not need in versions later 1.5.1
