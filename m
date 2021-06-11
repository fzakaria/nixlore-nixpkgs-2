From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: update cuda_opt_flow.patch
Date: Fri, 11 Jun 2021 23:03:07 +0000
Message-ID: <126632.c859949204@nixpkgs.nixlore.dev>
In-Reply-To: <126632@nixpkgs.nixlore.dev>
References: <126632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126632#issuecomment-859949204
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dsxmachina to test this
```
nixpkgs.overlays = let
    pkgsMaster = import ( pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "04e8ab8fdf8c8009741a8ebb26e4cd8e2cb6bd61";
    sha256 = "1m5svypcw8pkaybcqfkdk963h8agahh8ybx2zad5zw0d9a8hab40";
    });

    masterOverlay = self: super: {
      master = super.callPackage pkgsMaster { config = super.config; };
    };

  in
  [
    masterOverlay
  ];
```
and add `(master.opencv.override { enableCuda = true; })` to systemPackages
