From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tizonia-openmax-il: init at 0.22.0
Date: Tue, 09 Feb 2021 11:02:56 +0000
Message-ID: <98217.rc572792013@nixpkgs.nixlore.dev>
In-Reply-To: <98217.patch.19c7fc277d6d@nixpkgs.nixlore.dev>
References: <98217@nixpkgs.nixlore.dev> <98217.patch.19c7fc277d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98217#discussion_r572792013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tizonia-openmax-il/default.nix b/pkgs/applications/audio/tizonia-openmax-il/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "059iml5l9d7izhvci1f6piwbprzfrk12315pkifhyzbyxcd5fny9";
> +  };
> +
> +  preConfigure = ''
> +    export BOOST_INCLUDEDIR="${stdenv.lib.getDev boost}/include";
> +    export BOOST_LIBRARYDIR="${stdenv.lib.getLib boost}/lib";

```suggestion
    export BOOST_INCLUDEDIR="${lib.getDev boost}/include";
    export BOOST_LIBRARYDIR="${lib.getLib boost}/lib";
```
