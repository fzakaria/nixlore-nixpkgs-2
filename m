From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 15 Dec 2021 15:02:27 +0000
Message-ID: <150595.rc769710625@nixpkgs.nixlore.dev>
In-Reply-To: <150595.rc768239209@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.rc768239209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r769710625
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -5,47 +5,51 @@
> [...]
> +  format = "pyproject";
>  
>    disabled = !isPy3k;
>  
> -  nativeBuildInputs = [ sip_4 qtbase ];
> -  buildInputs = [ qscintilla ];
> -  propagatedBuildInputs = [ pyqt5 ];
> +  nativeBuildInputs = [ sip ];

Apologies for my slowness -- I did see it in the `propagatedBuildInputs`, but my nix skills may be a bit lacking as this is my first PR. I can't seem to get nixpkgs to recognize `pyqt5_sip` as an available package instead, whether it's including it instead of `sip`/`pyqt5` or trying it as an attribute of `pyqt5`. Regardless, the package seems to build as noted further down, but still happy to pursue this further.
