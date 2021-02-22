From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.shapely: fix build
Date: Mon, 22 Feb 2021 19:45:11 +0000
Message-ID: <114027.rc580540366@nixpkgs.nixlore.dev>
In-Reply-To: <114027.patch.af15d4f74f58@nixpkgs.nixlore.dev>
References: <114027@nixpkgs.nixlore.dev> <114027.patch.af15d4f74f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114027#discussion_r580540366
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -36,7 +36,7 @@ buildPythonPackage rec {
>    # Disable the tests that improperly try to use the built extensions
>    checkPhase = ''
>      rm -r shapely # prevent import of local shapely
> -    py.test tests
> +    py.test -k 'not test_svg' tests

Can you instead of disabling the test import the following patch to the patches list?

```
    # included in next release.
    (fetchpatch {
      url = "https://github.com/Toblerity/Shapely/commit/ea5b05a0c87235d3d8f09930ad47c396a76c8b0c.patch";
      sha256 = "sha256-egdydlV+tpXosSQwQFHaXaeBhXEHAs+mn7vLUDpvybA=";
    })
```
