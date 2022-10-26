From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallabag: 2.5.1 -> 2.5.2
Date: Wed, 26 Oct 2022 14:55:21 +0000
Message-ID: <197111.rc1005798875@nixpkgs.nixlore.dev>
In-Reply-To: <197111.rc1005796260@nixpkgs.nixlore.dev>
References: <197111@nixpkgs.nixlore.dev> <197111.rc1005796260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197111#discussion_r1005798875
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -15,15 +15,15 @@
> [...]
>    inherit pname version;
>  
> -  # GitHub distribution does not include vendored files
> +  # Release tarball includes vendored files
>    src = fetchurl {
> -    url = "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz";
> -    hash = "sha256-vurjWI5Sh/SFPtxd5cHaaw7edcAzNub/duhOUF+Wshk=";
> +    url = "https://github.com/wallabag/wallabag/releases/download/${version}/wallabag-${version}.tar.gz";

Because I have to manually poke them to update it every so often while they update the GitHub archive during release. They're the same tarball after all, I checked the hash of previous versions.

Could make it a list though.
