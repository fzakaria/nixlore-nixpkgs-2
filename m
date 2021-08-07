From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxConfig: fix build
Date: Sat, 07 Aug 2021 23:53:34 +0000
Message-ID: <132497.rc684691424@nixpkgs.nixlore.dev>
In-Reply-To: <132497.rc683535233@nixpkgs.nixlore.dev>
References: <132497@nixpkgs.nixlore.dev> <132497.rc683535233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132497#discussion_r684691424
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21452,12 +21452,17 @@ in
>      inherit name src;
>      depsBuildBuild = [ buildPackages.stdenv.cc ]
>        ++ lib.optionals (lib.versionAtLeast version "4.16") [ buildPackages.bison buildPackages.flex ];
> +    prePatch = ''

You should say why you propose this change.

Here I stopped a few seconds and thought. I can see *one* use case. If the derivation is overriden with a patch that adds files under `scripts/` that requires to be patched, the `prePatch` step wouldn't have patched their shebangs.

Still, I don't know why **you** want this change to be made.
