From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Wed, 14 Jun 2023 10:14:54 +0000
Message-ID: <236389.rc1229363539@nixpkgs.nixlore.dev>
In-Reply-To: <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1229363539
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -223,14 +223,15 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>    discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };

I think we should have a cross compiled version of the linux builder available. Gabriella's solution is great and robust / low maintenance because it reuses existing builds. However, as an alternate, potentially simpler solution to the bootstrapping problem, it would be great to have a cross compiled configuration on Hydra and in the cache (although the cache is not a requirement in this case, which is actually the whole point, it's always nice to have some cache).


```suggestion
  linuxBuilder_cross = linuxBuilder.override (o: { modules = o.modules ++ [{
    nixpkgs.buildPlatform = stdenv.buildPlatform;
  }]; });
```

I think you'd also have to change `nixpkgs.system` in the default config to `nixpkgs.hostPlatform`.

(These `*Platform` ones are new options that are a bit friendlier than the old `crossSystem`/`localSystem` combination.)
