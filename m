From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 12:03:25 +0000
Message-ID: <216855.c1435654223@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435654223
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, the issue might be caused by a similar reason, and I'd agree it's a common pitfall for new users, but I'd say most docs/tutorials point out the src update requirement. I think the core issue is that you need to come up with special tricks like overriding `buildGraalvmNativeImage` with `override` which is not something a newbie can figure out by themselves for sure, unlike the `src` thing.

Ok, there was a dumb issue that needed all the `override`+`overrideAttrs` workaround that is now fixed.

With [94c485b](https://github.com/NixOS/nixpkgs/pull/216855/commits/94c485bcd414f091693f511b46e5f10f68915ef7), no need to `override` the derivations from `buildGraalvmNativeImage`. `overrideAttrs` should be enough:

```nix
pkgs.zprint.overrideAttrs (old: rec {
  inherit (old) pname;
  version = "1.2.4";
  src = pkgs.fetchurl {
    url = "https://github.com/kkinnear/${pname}/releases/download/${version}/${pname}-filter-${version}";
    sha256 = "sha256-PWdR5jqyzvTk9HoxqDldwtZNik34dmebBtZZ5vtva4A=";
  };
  jar = src;
})
```

This works for me and there is no need for weird hacks or complicating this derivation further.

Also, this is more inline what I was thinking when overriding. I don't like having too much magic for setting `jar` because this will probably cause some issues in derivations that uses both set to different things, like `clojure-lsp`.

Does this like a good solution @jakubgs?
