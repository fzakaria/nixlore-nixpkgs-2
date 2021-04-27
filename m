From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-icon-theme: init at 2021-01-21
Date: Tue, 27 Apr 2021 12:43:45 +0000
Message-ID: <120660.rc621171318@nixpkgs.nixlore.dev>
In-Reply-To: <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
References: <120660@nixpkgs.nixlore.dev> <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120660#discussion_r621171318
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tela-icon-theme/default.nix b/pkgs/data/icons/tela-icon-theme/default.nix
> @@ -0,0 +1,34 @@
> +{ fetchFromGitHub, gtk3, hicolor-icon-theme, lib, stdenv }:

```suggestion
{ fetchFromGitHub, gtk3, hicolor-icon-theme, jdupes, lib, stdenv }:
```
This package is too big (about 732 MB), but many files are repeated in the theme variations. Symlinks can be used to reduce the needed space, and `jdupes` can help with this (reducing to about 185 MB).
