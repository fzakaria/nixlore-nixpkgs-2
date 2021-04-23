From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 23 Apr 2021 06:01:44 +0000
Message-ID: <93327.c825410447@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-825410447
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of this thread has been talking about finding easier ways to identify historic nixpkgs commits that contain certain versions, and then installing packages from those. It's been mentioned but maybe not emphasized: you probably don't want to do that. Because of how Nix works, when you install packages from a commit, you get the package built with all its dependencies all the way down to libc at that point in time (which probably have more security vulnerabilities, etc.). If the target package is _really_ old, then maybe that's what you want, because it won't build with more recent dependencies, but I imagine more often you want to just build an older version as it would be built if it was still part of the current system, or if you downloaded the source and build it manually on the current system.

The best way to do that, in most cases, would be overriding the `version` and/or `src` attribute of the package you want. You can do that easily in an overlay, or in shell.nix, or wherever you like. The package will get built from source, because you're building it against a different set of dependencies.

I just did a `git log` in my nixpkgs and picked a package at random: squid, currently at 4.14. Let's say I wanted to use 4.6. I'd do this (copying `version` and `src` from `pkgs/servers/squid/default.nix` and then changing them:
```nix
with import <nixpkgs> {
  overlays = [
    (self: super: {
      squid_4_6 = super.squid.overrideAttrs (old: rec {
        version = "4.6";
        src = self.fetchurl {
          url = "http://www.squid-cache.org/Versions/v4/${old.pname}-${version}.tar.xz";
          sha256 = "0h9x63h0ljz4w1arj1rqhcyiwiqn89fdy1f6qi153454sgjssnq1";
        };
      });
    })
  ];
};
mkShell {
  buildInputs = [ squid_4_6 ];
}
```
If I had to go back to 3.5, that's a little harder. I'd do `git log pkgs/servers/squid` and find the commit that removed 3.x (948b3e34a51e), and copy the derivation out of that and stick it in my overlay.

I tried to do the `version`/`src` thing with @jeff-hykin's example of Lua 5.0, but the Lua build is too complicated (it has a bunch of system- and version-dependent patches). I ended up using `git log` to find the commit that removed 5.0 (544eaaa52b59) and copying the derivation out of that, and it worked fine.

Should that derivation be available in nixpkgs or a user-contributed library of derivations? Well, the commit message says that Lua 5.0 has open security issues that are not fixed... it doesn't seem unreasonable to me that someone who needs such an old version might have to spend a few minutes getting it working.

Btw, the example given above to install Python 3.6 on Ubuntu/Debian doesn't work anymore even on Ubuntu 20.04, so I don't think it's accurate to say that other distros have solved this problem. When I used Ubuntu (and Redhat long before that) I remember trying to install older versions by downloading .debs/.rpms for previous OS releases and installing them manually, and then fighting through various library incompatibilities... with Nix it might take more work up front to get what you're looking for but at least you know it'll work once you build it.

---

A final point worth noting: fundamentally, nix works with derivation hashes and not version numbers because version numbers don't really mean all that much. Upstream might re-release a last-minute bug fix with the same number, nixpkgs (and other distros) apply patches on top of upstream, build flags turn on and off parts of the code, etc. A version number isn't enough to fully specify what you want to be installed/built, so having to be very explicit about what you want (either copying an old derivation, overriding attributes of one, or pulling one from an older commit) seems natural and expected in the nix world.
