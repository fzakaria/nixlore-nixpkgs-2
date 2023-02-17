From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] embree, openimagedenoise: Fix build failure due to TBB split
Date: Fri, 17 Feb 2023 19:26:04 +0000
Message-ID: <216844.c1435133913@nixpkgs.nixlore.dev>
In-Reply-To: <216844@nixpkgs.nixlore.dev>
References: <216844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216844#issuecomment-1435133913
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting, it works (and is just building Blender fine on my local system) with this overlay, not including this PR:

```nix
      (final: prev: {
        # TODO: this overlay can be removed after https://github.com/NixOS/nixpkgs/pull/216844 is merged
        embree = prev.embree.overrideAttrs(old: rec {
          cmakeFlags = old.cmakeFlags ++ ["-DTBB_ROOT=${final.tbb}" "-DTBB_INCLUDE_DIR=${final.tbb.dev}/include"];
        });
        openimagedenoise = prev.openimagedenoise.overrideAttrs(old: rec {
          cmakeFlags = ["-DTBB_ROOT=${final.tbb}" "-DTBB_INCLUDE_DIR=${final.tbb.dev}/include"];
        });
      })
```

EDIT: anyway I'll stop now since this isn't really relevant for the PR
