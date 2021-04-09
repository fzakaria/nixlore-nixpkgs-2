From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Fri, 09 Apr 2021 19:43:11 +0000
Message-ID: <118921.rc610867376@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r610867376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  inherit version;
> +  inherit binary-deps-version;
> +  src = fetchgit {
> +    url = "https://github.com/Unvanquished/Unvanquished.git";
> +    rev = "v${version}";
> +    sha256 = "1x943sxbgd41dhhc4j43y8vdwj74g9rbxyz1d7an82zbjsp34lak";
> +  };
> +  cmakeFlags = "-DBUILD_CGAME=NO -DBUILD_SGAME=NO";

```suggestion
  cmakeFlags = [ "-DBUILD_CGAME=NO" "-DBUILD_SGAME=NO" ];
```
