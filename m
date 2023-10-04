From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Wed, 04 Oct 2023 07:15:53 +0000
Message-ID: <257780.c1746275924@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1746275924
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Almost ready. I just need to clean up the nix code.

Completely forgot `wrapper.nix`. 

Okay, so, currently we have a couple of decisions to make.

## Version naming conventions

So far I've gotten three options

### all on top-level
Based on naming convention of `boost`, but using `inherit (recurseIntoAttrs` for specific versions. It has the advantage of not break overrides but it is expensive. 
Also, `all-packages.nix` needs to update every minor version change.

- blender
- blender-lts
- blender-hip
- blender-hip-lts
- blender_3_x
- blender-hip_3_x

### with `blenderVersions`(currently implmented)
Based on `nixVersions`, might remove `blender-hip-lts` and leave `blender-hip` only for backwards compatibility. Doesn't need changes to `all-packages.nix` for minor version updates. My preferred choice.

- blender
- blender-lts
- blender-hip
- blender-hip-lts
- blenderVersions
  - blender_3_x
  - blender-hip_3_x
  - lts
  - stable

### condensed `blenderVersions`
Users can define `blenderVersions.blender_3_x.override { hipSupport = true; };` if they want it. Generates the least amount of package entries in `blenderVersions`.

- blender
- blender-lts
- blender-hip
- blender-hip-lts
- blenderVersions
  - blender_3_x
  - lts
  - stable


## blender-with-packages

From what I understand, `blender-with-packages` is a wrapper for Blender, but I don't understand how it works. 

I assume it allows other packages to work with Blender, like using `bpy`. I think, at it's current state, it only works with the `blender` alias. Would it be feasible to generate a wrapper for each Blender version (`blenderVersions.blender_3_x-with-packages`)?

But then for existing packages in nixpkgs (i'm only aware of `bpycv` so far), how would they implement their package for multiple versions of Blender?

Opinions? @lucasew (for `bpycv`) @veprbl @pennae @cillianderoiste
