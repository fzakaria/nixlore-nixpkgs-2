From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Sun, 17 Apr 2022 19:06:41 +0000
Message-ID: <166135.rc851793045@nixpkgs.nixlore.dev>
In-Reply-To: <166135.rc851345697@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.rc851345697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851793045
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hbase/default.nix b/pkgs/servers/hbase/default.nix
> @@ -1,22 +1,55 @@
> [...]
> -  };
> +let common = { version, hash, urlSuffix ? "", jdk ? jdk11_headless, tests }:
> +  stdenv.mkDerivation rec {
> +    pname = "hbase";
> +    inherit version;
> +
> +    src = fetchurl {
> +      url = "mirror://apache/hbase/${version}/hbase-${version}${urlSuffix}-bin.tar.gz";

I must have added it before dropping 0.98. That version had `-hadoop2` at the end of the URL. Updated the PR to remove this.
