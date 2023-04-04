From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Tue, 04 Apr 2023 23:19:46 +0000
Message-ID: <222254.rc1157856416@nixpkgs.nixlore.dev>
In-Reply-To: <222254.patch.f8c705059f98@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.patch.f8c705059f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1157856416
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, python3
> +, fetchPypi
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

Since you used `python3Packages.callPackage` in `all-packages.nix`, you should be able to accept `buildPythonApplication`, `poetry-core`, `colorama`, etc all as arguments at the top of the file

Was there a particular reason to only accept the `python3` argument?
