From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Thu, 25 Aug 2022 20:56:08 +0000
Message-ID: <187620.rc955416875@nixpkgs.nixlore.dev>
In-Reply-To: <187620.patch.a85dfbaaf116@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.patch.a85dfbaaf116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955416875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -30,22 +30,69 @@ let
> [...]
> +      #!/bin/sh
> +      # Parts of this file are extracted from:
> +      #   - kde-workspace (kdm/kfrontend/genkdmconf.c)
> +      #     Copyright (C) 2001-2005 Oswald Buddenhagen <ossi@kde.org>
> +      #   - sddm (data/scripts/Xsession)
> +      #     Copyright (C) 2016 Pier Luigi Fiorini <pierluigi.fiorini@gmail.com>
> +
> +      echo $SHELL > /tmp/shell

We should not hardcode the path and use mktemp instead.
