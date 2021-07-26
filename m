From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Mon, 26 Jul 2021 00:02:11 +0000
Message-ID: <127798.rc676222167@nixpkgs.nixlore.dev>
In-Reply-To: <127798.patch.a21caa7f193f@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev> <127798.patch.a21caa7f193f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#discussion_r676222167
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./no-usr-local-search-paths.patch
> -    ./fix-failing-test.patch
>    ];

```suggestion
  ] ++ lib.optionals (!withRecommendedPackages) [
    (fetchpatch {
       name = "fix-tests-without-recommended-packages.patch";
       url = "https://github.com/wch/r-source/commit/7715c67cabe13bb15350cba1a78591bbb76c7bac.patch";
       # this part of the patch reverts something that was committed after R 4.1.0, so ignore it.
       excludes = [ "tests/Pkgs/xDir/pkg/DESCRIPTION" ];
       sha256 = "sha256-iguLndCIuKuCxVCi/4NSu+9RzBx5JyeHx3K6IhpYshQ=";
    })
    (fetchpatch {
      name = "use-codetools-conditionally.patch";
      url = "https://github.com/wch/r-source/commit/7543c28b931db386bb254e58995973493f88e30d.patch";
      sha256 = "sha256-+yHXB5AItFyQjSxfogxk72DrSDGiBh7OiLYFxou6Xlk=";
    })   
  ];
```
