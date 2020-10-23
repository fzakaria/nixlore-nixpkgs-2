From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift-plasma-applet: add patch for compatibility with redshift 1.12 update
Date: Fri, 23 Oct 2020 23:02:38 +0000
Message-ID: <101471.rc511190383@nixpkgs.nixlore.dev>
In-Reply-To: <101471.rc511176948@nixpkgs.nixlore.dev>
References: <101471@nixpkgs.nixlore.dev> <101471.rc511176948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101471#discussion_r511190383
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
> @@ -1,24 +1,33 @@
> [...]
> -    repo = "plasma-applet-redshift-control";
> -    rev = "v${version}";
> -    sha256 = "122nnbafa596rxdxlfshxk45lzch8c9342bzj7kzrsjkjg0xr9pq";
> +  src = fetchgit {
> +      url = "https://invent.kde.org/plasma/plasma-redshift-control.git";
> +      rev = "8b889f48988ede33ab28a7215e70ab2bdf1d0235";
> +      sha256 = "1i8rhn4jdkhcfcia866d171j4251f9yn9a3577kli8v2wmfpcpn6";
>    };

The most recent release is broken with the most recent version of redshift binary. <https://github.com/NixOS/nixpkgs/issues/83250>

This specific commit fixes it: <https://invent.kde.org/plasma/plasma-redshift-control/-/commit/898c3a4cfc6c317915f1e664078d8606497c4049> so I thought it would be better to update the package src.

Would it be better to directly `substituteInPlace` the fix now, and then remove the quick fix on next release?
