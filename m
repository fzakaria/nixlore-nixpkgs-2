From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Tue, 14 Dec 2021 16:55:46 +0000
Message-ID: <150595.rc768863538@nixpkgs.nixlore.dev>
In-Reply-To: <150595.rc768239209@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.rc768239209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r768863538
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

Is `pyqt5_sip` accessible outside of the pyqt recipe?
