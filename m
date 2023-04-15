From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: fix FileChooserDialog with language bindings that uses dlopen
Date: Sat, 15 Apr 2023 15:38:47 +0000
Message-ID: <226239.rc1167569596@nixpkgs.nixlore.dev>
In-Reply-To: <226239.patch.02ace9bb9da8@nixpkgs.nixlore.dev>
References: <226239@nixpkgs.nixlore.dev> <226239.patch.02ace9bb9da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226239#discussion_r1167569596
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -81,6 +82,10 @@ stdenv.mkDerivation rec {
>    patches = [
>      # https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1501059486
>      ./patches/4.0-fix-darwin-build.patch
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5696.patch";

Looks like a mutable URL, which may have different content over time.
