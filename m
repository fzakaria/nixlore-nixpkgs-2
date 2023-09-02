From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkscape: 1.2.2 -> 1.3, lib2geom: 1.2.2 -> 1.3
Date: Sat, 02 Sep 2023 13:12:24 +0000
Message-ID: <245431.rc1313827355@nixpkgs.nixlore.dev>
In-Reply-To: <245431.patch.aae20a0f4329@nixpkgs.nixlore.dev>
References: <245431@nixpkgs.nixlore.dev> <245431.patch.aae20a0f4329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245431#discussion_r1313827355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -15,27 +15,17 @@
> [...]
> -    # https://gitlab.com/inkscape/lib2geom/-/issues/49
> -    (fetchpatch {
> -      name = "expect-double-eq-in-choose-test.patch";
> -      url = "https://gitlab.com/inkscape/lib2geom/-/commit/5b7c75dd3841cb415f163f0a81f556c57d3e0a83.patch";
> -      sha256 = "RMgwJkylrGFTTrqBzqs5j2LMSLsHhcE/UT1pKBZnU50=";
> -    })
> -  ];
> -

Per [upstream recommendation](https://gitlab.com/inkscape/lib2geom/-/issues/63#note_1526186398), please add something like the following under the `doCheck` to make it build on aarch64:

```nix
  # TODO: Update cmake hook to make it simpler to selectively disable cmake tests: #113829
  checkPhase = let
    disabledTests =
      lib.optionals stdenv.isAarch64 [
        # Broken on all platforms, test just accidentally passes on some.
        # https://gitlab.com/inkscape/lib2geom/-/issues/63
        "elliptical-arc-test"
      ];
  in ''
    runHook preCheck
    ctest --output-on-failure -E '^${lib.concatStringsSep "|" disabledTests}$'
    runHook postCheck
  '';
```
