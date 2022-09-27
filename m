From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport updateScript fixes from GNOME branch
Date: Tue, 27 Sep 2022 23:46:24 +0000
Message-ID: <193119.rc981816701@nixpkgs.nixlore.dev>
In-Reply-To: <193119.rc981800827@nixpkgs.nixlore.dev>
References: <193119@nixpkgs.nixlore.dev> <193119.rc981800827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193119#discussion_r981816701
X-GitHub-Login: jtojnar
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

> This means that only versions smaller than `40.alpha` will be considered, right?

That is correct, the upper bound is open/exclusive.

> And if `freeze` is `true` (instead of a string), only versions smaller than the upper bound (automatically calculated as 1 plus the minor version) will be considered, right?

Correct, the boolean `freeze` was meant for the old GNOME versioning scheme, still used by some libraries, where the libraries broke API compatibility in a minor version bump. `glibmm` & co. come to mind as the worst offenders.
