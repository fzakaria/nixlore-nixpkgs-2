From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.debugpy: gate attach support by gdb support
Date: Sun, 12 Feb 2023 12:51:32 +0000
Message-ID: <211880.rc1103797455@nixpkgs.nixlore.dev>
In-Reply-To: <211880.patch.f958857c2606@nixpkgs.nixlore.dev>
References: <211880@nixpkgs.nixlore.dev> <211880.patch.f958857c2606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211880#discussion_r1103797455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -51,14 +46,21 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  ]
> +  ++ lib.optional attachToProcessSupport (substituteAll {
> +    src = ./hardcode-gdb.patch;
> +    inherit gdb;
> +  })
> +  ++ lib.optional (!attachToProcessSupport)
> +    ./disable-attach-pid-test-runner.patch;

Can we modify the patches, so that we don't need to make them conditional?
