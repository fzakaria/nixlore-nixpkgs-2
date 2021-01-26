From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Tue, 26 Jan 2021 13:56:14 +0000
Message-ID: <109585.rc564527441@nixpkgs.nixlore.dev>
In-Reply-To: <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r564527441
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub }:

It will be needed to generate the `icon-theme.cache` file using the `gtk-update-icon-cache` from `gtk3`. It should also depend on the parent themes mentioned in `index.theme`.

```suggestion
{ lib, stdenv, fetchFromGitHub, gtk3, breeze-icons, gnome-icon-theme, hicolor-icon-theme }:
```
