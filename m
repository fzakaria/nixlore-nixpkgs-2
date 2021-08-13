From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2021.08.02 -> 2021.08.10
Date: Fri, 13 Aug 2021 12:49:27 +0000
Message-ID: <133762.rc688487908@nixpkgs.nixlore.dev>
In-Reply-To: <133762.patch.35495aa0553a@nixpkgs.nixlore.dev>
References: <133762@nixpkgs.nixlore.dev> <133762.patch.35495aa0553a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133762#discussion_r688487908
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -10,18 +9,20 @@
> [...]
> -    repo = "yt-dlp";
> -    rev = version;
> -    sha256 = "QEJKOZGVQNXLU8GfTbwBx2Zv3KO++ozTJcXLWxXA4hI=";
> +  version = "2021.08.10";
> +
> +  src = fetchPypi {
> +    inherit pname;
> +    version = with lib; concatMapStringsSep "." (removePrefix "0") (with versions; [(major version) (minor version) (patch version)]);

I don't know a better way to remove the leading zeros from package version, suggestions welcome.
