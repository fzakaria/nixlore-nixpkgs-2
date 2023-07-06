From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Thu, 06 Jul 2023 02:11:24 +0000
Message-ID: <241717.rc1253836884@nixpkgs.nixlore.dev>
In-Reply-To: <241717@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1253836884
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/development/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +, qtsystems
> +, ubuntu-themes
> +, wrapQtAppsHook
> +, xvfb-run
> +}:
> +
> +let
> +  listToQtVar = list: suffix: lib.strings.concatMapStringsSep ":" (drv: "${lib.getBin drv}/${suffix}") list;

`listToQtVar = suffix: lib.makeSearchPathOutput "bin" suffix;`

This should be simpler, haven't tested
