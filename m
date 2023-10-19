From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qtct` is generally poorly supported by NixOS/HM
Date: Thu, 19 Oct 2023 16:53:46 +0000
Message-ID: <260696.c1771373862@nixpkgs.nixlore.dev>
In-Reply-To: <260696@nixpkgs.nixlore.dev>
References: <260696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260696#issuecomment-1771373862
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened a PR to fix the remaining issues in the NixOS module: https://github.com/NixOS/nixpkgs/pull/262051.

> When using the qt NixOS module, applications launched via systemd services aren't themed, but applications launched via Hyprland are.

Are you talking about `systemd` services launched by Home-Manager right? You will need to import the correct variables (`QT_QPA_PLATFORMTHEME`, `QT_STYLE_OVERRIDE`, `QT_PLUGIN_PATH` and `QML2_IMPORT_PATH`) using `systemd.user.sessionVariables` to make it work correctly.
