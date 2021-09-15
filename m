From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.44.1 -> 0.45.1 and added aarch64 support
Date: Wed, 15 Sep 2021 16:33:59 +0000
Message-ID: <137703.rc709357840@nixpkgs.nixlore.dev>
In-Reply-To: <137703.rc709203225@nixpkgs.nixlore.dev>
References: <137703@nixpkgs.nixlore.dev> <137703.rc709203225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137703#discussion_r709357840
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,20 +1,26 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "navidrome";
> -  version = "0.44.1";
> +  version = "0.45.1";
>  
> -  src = fetchurl {
> +
> +  src = fetchurl (if pkgs.system == "x86_64-linux"

Something like this is better?
```nix
src =
    let
      src_x86_64 = {
        url = "https://github.com/deluan/navidrome/releases/download/v${version}/navidrome_${version}_Linux_x86_64.tar.gz";
        sha256 = "sha256-TZcXq51sKoeLPmcRpv4VILDmS6dsS7lxlJzTDH0tEWM=";
      };
      src_aarch64 = {
        url = "https://github.com/deluan/navidrome/releases/download/v${version}/navidrome_${version}_Linux_arm64.tar.gz";
        sha256 = "sha256-Va0DSmemj8hsaywoP6WKo/x+QQzSNwHCpU4VWs5lpbI=";
      };
    in
    fetchurl (
      if system == "x86_64-linux" then src_x86_64
      else if system == "aarch64-linux" then src_aarch64
      else throw "Navidrome is supported only for \"x86_64-linux\" and \"aarch64-linux\" platforms"
    );
```

I used just a condition because of the `meta.platforms` option.
