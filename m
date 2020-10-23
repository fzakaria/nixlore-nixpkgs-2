From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift-plasma-applet: add patch for compatibility with redshift 1.12 update
Date: Fri, 23 Oct 2020 22:10:20 +0000
Message-ID: <101471.rc511176948@nixpkgs.nixlore.dev>
In-Reply-To: <101471.patch.d274ef1aa4d5@nixpkgs.nixlore.dev>
References: <101471@nixpkgs.nixlore.dev> <101471.patch.d274ef1aa4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101471#discussion_r511176948
X-GitHub-Login: worldofpeace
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

changing the source but not the version is incorrect. Generally, we shouldn't use a non released version of something when there are official releases. I do see from kotelnik/** it was moved under the KDE umbrella, but still no new release. Please see the manual on `unstable` and `YYYY-MM-DD` versioning
