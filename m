From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage: EACCES: permission denied, unlink '/nix/store/...
Date: Tue, 21 Jun 2022 01:49:29 +0000
Message-ID: <174114.c1161076950@nixpkgs.nixlore.dev>
In-Reply-To: <174114@nixpkgs.nixlore.dev>
References: <174114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174114#issuecomment-1161076950
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because Yarn is designed with the assumption that it can freely modify installed modules, which isn't going to work on store paths. Additionally Yarn tends to hard code store paths into its cache, which isn't traceable by Nix, so it can be difficult to find or predict which paths you would need to "copy" into a RW area. Even if you could, changing locator tags to point to the new location will cause yarn to rebuild every tarball in the cache.

Honestly it's a mess. I've spent about 3 months trying to get a 6000+ package Yarn tool chain nixified and I've finally accepted that Yarn and Nix are incompatible "in the general case".

You can definitely build a lot of stuff without issues, but Yarn's requirements for caching are fundamentally at odds with Nix's. This means you really have to build a full yarn cache from scratch in your derivation, and you can't recycle any parts of it in another - which really really sucks. The spots where you get in trouble are attempts to run `yarn build` on anything that isn't explicitly in your build area - this means any package with an install script that you try to pass in using a store path, so `fetchGit` and `fetchTree` style fetchers are out of the question unless you explicitly copy them. 

NPM is significantly easier to work with and I strongly recommend it.
