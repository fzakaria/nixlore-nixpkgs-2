From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxConfig: fix build
Date: Sun, 08 Aug 2021 00:20:38 +0000
Message-ID: <132497.rc684693408@nixpkgs.nixlore.dev>
In-Reply-To: <132497.rc683535233@nixpkgs.nixlore.dev>
References: <132497@nixpkgs.nixlore.dev> <132497.rc683535233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132497#discussion_r684693408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21452,12 +21452,17 @@ in
>      inherit name src;
>      depsBuildBuild = [ buildPackages.stdenv.cc ]
>        ++ lib.optionals (lib.versionAtLeast version "4.16") [ buildPackages.bison buildPackages.flex ];
> +    prePatch = ''

Changing files in prePatch breaks upstream patches.

I am to lazy to write that under every suggestion.
