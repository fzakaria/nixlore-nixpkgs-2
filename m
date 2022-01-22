From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [staging-next] Fix meson builds
Date: Sat, 22 Jan 2022 19:24:49 +0000
Message-ID: <156192.rc790176650@nixpkgs.nixlore.dev>
In-Reply-To: <156192.rc790176330@nixpkgs.nixlore.dev>
References: <156192@nixpkgs.nixlore.dev> <156192.rc790176330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156192#discussion_r790176650
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -15,12 +15,17 @@ in stdenv.mkDerivation rec {
> [...]
> +    # Fixes build with vala >=0.42
>      (fetchpatch {
>        url = "https://gitlab.gnome.org/GNOME/libhttpseverywhere/commit/6da08ef1ade9ea267cecf14dd5cb2c3e6e5e50cb.patch";
>        sha256 = "1nwjlh8iqgjayccwdh0fbpq2g1h8bg1k1g9i324f2bhhvyhmpq8f";
>      })
> +    # fix build with meson 0.60
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/libhttpseverywhere/-/merge_requests/1.patch";

Perhaps in case you'll need to change the contents of the MR?  But then I suspect that the commit hash will also get unreachable eventually.
