From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-analyzer: 2021-03-22 -> 2021-04-05
Date: Fri, 09 Apr 2021 13:40:08 +0000
Message-ID: <118833.rc610634661@nixpkgs.nixlore.dev>
In-Reply-To: <118833.rc609997915@nixpkgs.nixlore.dev>
References: <118833@nixpkgs.nixlore.dev> <118833.rc609997915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118833#discussion_r610634661
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
> @@ -17,6 +17,24 @@ rustPlatform.buildRustPackage {
> [...]
> +      url = "https://github.com/rust-analyzer/rust-analyzer/commit/bc5c86543b1bf384555471415dee770888a1781d.patch";
> +      sha256 = "sha256-IfPe8dx2UQO+zMZ8u3qzVqDeyfcMhq46ZKEMQvDCzXA=";
> +    })
> +    (fetchpatch { # Use arrayvec 0.6
> +      url = "https://github.com/rust-analyzer/rust-analyzer/commit/9787bddac577a6aa24388fb91286474a7a8cf0bc.patch";
> +      sha256 = "sha256-pypbzMNJ8ywUp4pA+UQ3dsqrg2tVf0bNt4CE22w7aVk=";
> +    })
> +  ];

> Patches required before rust 1.51.0 to revert commits updating arrayvec.

Currently we have 1.50.0 in nixpkgs master, but these changes made it requires 1.51.0 to compile (1.51.0 is still in staging). This blocks rust-analyzer for some weeks. Here we **revert** some commits to made it compile on 1.50.0.
