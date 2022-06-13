From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Mon, 13 Jun 2022 12:42:02 +0000
Message-ID: <167249.rc895671410@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r895671410
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    requests
> +    stem
> +    waitress
> +  ];
> +
> +  # Disable tests because they require network connection
> +  doCheck = false;
> +

```suggestion

  passthru.tests = {
    inherit (nixosTests) whoogle-search;
  };
```
This way `nix-build -A whoogle-search.tests` will execute the NixOS test.
