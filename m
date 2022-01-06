From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Thu, 06 Jan 2022 09:28:19 +0000
Message-ID: <150595.rc779410640@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779410640
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
> @@ -1,33 +1,27 @@
> [...]
> -  sourceRoot = "QScintilla-${version}/Qt4Qt5";
> +  sourceRoot = "QScintilla_src-${version}/src";
>  
> -  buildInputs = [ (if withQt5 then qtbase else qt4) ];
> +  buildInputs = [ qtbase ];
>  
> -  propagatedBuildInputs = lib.optional (withQt5 && stdenv.isDarwin) qtmacextras;
> +  propagatedBuildInputs = lib.optional stdenv.isDarwin qtmacextras;

```suggestion
  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ qtmacextras ];
```
