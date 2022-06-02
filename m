From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch-ui: fix events table and notifications
Date: Thu, 02 Jun 2022 17:32:19 +0000
Message-ID: <175954.rc888212054@nixpkgs.nixlore.dev>
In-Reply-To: <175954.rc888166169@nixpkgs.nixlore.dev>
References: <175954@nixpkgs.nixlore.dev> <175954.rc888166169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175954#discussion_r888212054
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
> @@ -33,6 +38,7 @@ python3Packages.buildPythonApplication rec {
>    preBuild = ''
>      make -C ../proto ../ui/opensnitch/ui_pb2.py
>      pyrcc5 -o opensnitch/resources_rc.py opensnitch/res/resources.qrc
> +    sed -i 's/^import ui_pb2/from . import ui_pb2/' opensnitch/ui_pb2*

Oh it's been there for a while: https://github.com/evilsocket/opensnitch/blob/1.4.0/ui/Makefile

It's just that it never caused noticeable breakage until now.

I'll add a note referencing the Makefile. But, beyond that, calling the Makefile directly instead of doing it in the .nix involves more dependencies (for the i18 translations build) so I'll leave that to the permanent maintainers.
