From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Fri, 16 Sep 2022 23:01:34 +0000
Message-ID: <186689.rc973496213@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749689@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r973496213
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,138 @@
> [...]
> +, pyqt6-sip
> +, pyqt-builder
> +, qt6Packages
> +, withConnectivity ? false
> +, withMultimedia ? false
> +, withWebKit ? false
> +, withWebSockets ? false
> +, withLocation ? false

why exactly is this problematic? Building with webengine by default may be a bit overkill for applications that don't need it, as webengine is a pretty heavy dependency both build time wise, and on disk.

Also, when I packaged it, I put pyqt6-webengine in it's own package. It also has it's own [source](https://pypi.org/project/PyQt6-WebEngine/), so are you sure this even works? (I don't see you pulling the seperate pyqt-webengine source anywhere).
