From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 03 Mar 2022 17:01:01 +0000
Message-ID: <147077.c1058263779@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-1058263779
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Your `mergePatch` looks nice. There are some small differences I want to point out:
- `mergePatch` can't set fields to `null`, since it uses `null` to mean removal of an attribute
- Since `mergePatch` isn't based on modification functions, it's easy for information to be accidentally overridden
- `mergePatch` can only do static changes. It can't e.g. rename an attribute unless you access the previous value directly (outside of `mergePatch`)
- Accessing nested old attribute values outside of `mergePatch` is a bit inefficient, since you need to go through the attribute path again, e.g. the following needs to access `old.a.b.c` many times:
  ```nix
  let old = {
    a.b.c.x = 0;
    a.b.c.y = 1;
    a.b.c.z = 2;
  }; in mergePatch old {
    a.b.c.x = old.a.b.c.x + 1;
    a.b.c.y = old.a.b.c.y + 1;
    a.b.c.z = old.a.b.c.z + 1;
  }
  ```
- `mergePatch` is hard to use for dynamic updates, where the attribute paths to update are only determined through some processing. That is because the patch input to `mergePatch` is a nested attribute set, which is hard to process, since there's no way to indicate when the attribute path nesting ends and the data to process starts. This relates to `mapAttrsRecursiveCond`, which I think is pretty hard to understand and use properly

Major advantage to `mergePatch` is that it is much simpler to use for static updates (where it should also be faster), and that it has a proper specification backing it. So I think it would probably also be worthwhile to have it in nixpkgs, but I also think that it can't replace the function from this PR fully.
