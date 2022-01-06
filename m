From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Thu, 06 Jan 2022 09:26:33 +0000
Message-ID: <150595.rc779409443@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779409443
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -2,51 +2,53 @@
> [...]
>    disabled = !isPy3k;
>  
> -  nativeBuildInputs = [ sip_4 qtbase ];
> -  buildInputs = [ qscintilla ];
> -  propagatedBuildInputs = [ pyqt5 ];
> +  nativeBuildInputs = [ sip qmake pyqt-builder qscintilla ];
> +  buildInputs = [ qtbase ];
> +  propagatedBuildInputs = [ pyqt5 ] ++ lib.optional (stdenv.isDarwin) qtmacextras;

```suggestion
  propagatedBuildInputs = [ pyqt5 ] ++ lib.optionals stdenv.isDarwin [ qtmacextras ];
```
