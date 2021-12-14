From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Tue, 14 Dec 2021 17:00:27 +0000
Message-ID: <150595.rc768867669@nixpkgs.nixlore.dev>
In-Reply-To: <150595.rc768239209@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.rc768239209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r768867669
X-GitHub-Login: veprbl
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

It's in the `propagatedBuildInputs` of `pyqt5`.
