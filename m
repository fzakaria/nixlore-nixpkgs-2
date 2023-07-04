From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencolorio-2.2.0.drv, prevents blender-3.5.1.drv and system-path.drv from building
Date: Tue, 04 Jul 2023 15:52:21 +0000
Message-ID: <241125.c1620477216@nixpkgs.nixlore.dev>
In-Reply-To: <241125@nixpkgs.nixlore.dev>
References: <241125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241125#issuecomment-1620477216
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using a flake, this is how I was able to mitigate this until it's fixed.

I rolled back the changes from #238978 in a branch on my fork, and used it as an overlay for the affected packages like this:
```nix
  inputs = {
    ...
    nixpkgs-colorio-fix.url =
      "github:cafkafk/nixpkgs/cafkafkdev-colorio-downgrade";
    ...
  };
```

This is how you would add them to your overlay:
```nix
overlay = final: prev: {
  ...
  inherit (nixpkgs-colorio-fix.legacyPackages.${prev.system})
    zlib-ng minizip-ng;
  ...
}
```

Ofc, depending on how you do stuff, you'll have to fiddle with it a bit to get it to work.

I found this helpful: https://astrid.tech/2022/11/03/0/overlay-nixpkgs-pr/
