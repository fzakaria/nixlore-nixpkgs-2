From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkscape: 1.2.2 -> 1.3, lib2geom: 1.2.2 -> 1.3
Date: Sat, 02 Sep 2023 13:08:08 +0000
Message-ID: <245431.rc1313826860@nixpkgs.nixlore.dev>
In-Reply-To: <245431.patch.aae20a0f4329@nixpkgs.nixlore.dev>
References: <245431@nixpkgs.nixlore.dev> <245431.patch.aae20a0f4329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245431#discussion_r1313826860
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

Please cherry-pick https://gitlab.com/inkscape/lib2geom/-/commit/23d9393af4bee17aeb66a3c13bdad5dbed982d08.patch (might need other commits from https://gitlab.com/inkscape/lib2geom/-/merge_requests/102 to apply) to get it to build with clang (on Darwin).
