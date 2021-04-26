From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 26 Apr 2021 13:07:40 +0000
Message-ID: <112928.rc620278384@nixpkgs.nixlore.dev>
In-Reply-To: <112928.patch.a961aeadae1a@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev> <112928.patch.a961aeadae1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#discussion_r620278384
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9814,6 +9821,8 @@ in
>    gcc9Stdenv = overrideCC gccStdenv buildPackages.gcc9;
>    gcc10Stdenv = overrideCC gccStdenv buildPackages.gcc10;
>  
> +  fastStdenv = overrideCC gccStdenv (wrapNonDeterministicGcc gccStdenv buildPackages.gcc10);

I don't think we should provide this attribute since 1) it's undiscoverable; 2) there is a risk that people start using it in nixpkgs (or elsewhere), and then we end up with closure bloat and libgcc/libstdc++ conflicts; 3) building gcc is expensive.
