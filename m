From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prusa-Slicer Printables.com integration is broken
Date: Sat, 18 Jan 2025 17:42:41 +0000
Message-ID: <246261.c2599804674@nixpkgs.nixlore.dev>
In-Reply-To: <246261@nixpkgs.nixlore.dev>
References: <246261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246261#issuecomment-2599804674
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NovaViper not yet. It's an existing bug in the upstream PrusaSlicer software. I've tracked that bug down, and submitted PRs both upstream and here: prusa3d/PrusaSlicer#14010 and #374850.

If you don't want to wait for the fix, add the following as an overlay:

```nix
final: prev: let
  patch = final.fetchpatch {
    url = "https://github.com/prusa3d/PrusaSlicer/commit/cdc3db58f9002778a0ca74517865527f50ade4c3.patch";
    hash = "sha256-zgpGg1jtdnCBaWjR6oUcHo5sGuZx5oEzpux3dpRdMAM=";
  };
in {
  prusa-slicer = prev.prusa-slicer.overrideAttrs (prevAttrs: {
    patches = (prevAttrs.patches or []) ++ [patch];
  });
}
```

(For you or anyone else following along who wants to know _how_ to do that, it depends on your setup, but at least one of the options at https://nixos.wiki/wiki/Overlays should get you there.)
