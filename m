From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Tue, 14 Jun 2022 17:42:31 +0000
Message-ID: <176892.rc897119474@nixpkgs.nixlore.dev>
In-Reply-To: <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r897119474
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/unwrapped.nix b/pkgs/development/compilers/mozart/unwrapped.nix
> @@ -0,0 +1,89 @@
> [...]
> +    gmp
> +    emacs-nox
> +    jre_headless
> +    tcl
> +    tk
> +  ];
> +
> +  fixupPhase = "rm -rf $out/bin/oz $out/share/applications $out/share/icons";

I don't think we should do this. The unwrapped version should contain all the build results as they are installed by default, we shouldn't remove any of them.
