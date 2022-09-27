From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport updateScript fixes from GNOME branch
Date: Tue, 27 Sep 2022 23:11:07 +0000
Message-ID: <193119.rc981800827@nixpkgs.nixlore.dev>
In-Reply-To: <193119.patch.34d4ea2781a4@nixpkgs.nixlore.dev>
References: <193119@nixpkgs.nixlore.dev> <193119.patch.34d4ea2781a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193119#discussion_r981800827
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgweather/default.nix b/pkgs/development/libraries/libgweather/default.nix
> @@ -74,6 +74,8 @@ stdenv.mkDerivation rec {
>      updateScript = gnome.updateScript {
>        packageName = pname;
>        versionPolicy = "odd-unstable";
> +      # Version 40.alpha preceded version 4.0.
> +      freeze = "40.alpha";

_Only to check my understanding..._

This means that only versions smaller than `40.alpha` will be considered, right?

And if `freeze` is `true` (instead of a string), only versions smaller than the upper bound (automatically calculated as 1 plus the minor version) will be considered, right?
