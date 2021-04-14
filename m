From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox caches might refer to garbage collected builds.
Date: Wed, 14 Apr 2021 17:04:17 +0000
Message-ID: <119439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119439
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firefox (`firefox-bin`) relies on build-id to invalidate some of its internal caches. These caches might have content which is referencing absolute path of previous installs of Firefox.

When updating firefox dependencies without a firefox update, the build-id (timestamp of the build) would be identical. Thus none of the caches would be invalidated, and these caches would still reference the absolute path of the previous installation. This can cause issues where embedded addons are no longer found after a garbage collection.

The binary derivation for firefox should change the [`gToolkitBuildID`](https://searchfox.org/mozilla-central/source/__GENERATED__/toolkit/library/buildid.cpp#1) strings to make it different between builds which have different dependencies. 

One hackish idea would be to replace the last 4 digits `mmss` with a 4 digit number which is computed from the dependencies.

**Additional context**
See https://bugzilla.mozilla.org/show_bug.cgi?id=1704147

**Notify maintainers**
@taku0 @lovesegfault 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- firefox-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119439
