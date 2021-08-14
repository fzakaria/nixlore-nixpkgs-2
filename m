From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2021.08.02 -> 2021.08.10
Date: Sat, 14 Aug 2021 05:04:31 +0000
Message-ID: <133762.rc688864805@nixpkgs.nixlore.dev>
In-Reply-To: <133762.rc688487908@nixpkgs.nixlore.dev>
References: <133762@nixpkgs.nixlore.dev> <133762.rc688487908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133762#discussion_r688864805
X-GitHub-Login: mkg20001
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

Another way would be to do

```nix
builtins.replaceStrings [ ".0" ] [ "." ] "2020.01.01"
```

I think that should be slightly faster to compute
