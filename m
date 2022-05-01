From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python's pkgconfig and recent breakages (pycapnp, pyvips, ...)
Date: Sun, 01 May 2022 14:31:18 +0000
Message-ID: <171146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171146
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The issue

Moving `pkgconfig` to `nativeBuildInputs` broke a few python packages.

I noticed it with `pycapnp`, (#170796, #171139), but looking elsewhere it seems `pyvips` was similarly broken in 646b9a7dbc499e31d4ec57555c3b02a15af8e95e .

These changes are maybe correct in that build-time-only python deps belong in `nativeBuildInputs`, according to our docs and AFAICT, in practice.

## What's going on with pkgconfig?

`pkgconfig` seems special, and needs to be a "buildInput".

Looking into the issue a bit further:

`pkgconfig` needs `pkg-config` and for `pkg-config` to be able to find packages reliably.
I think what's going wrong here is explained by:

1.) `pkg-config` (native tool) in `pkgconfig` (python package) is listed in `propagatedNativeBuildInputs`.  This was done here: 3f7e683741583da08d2af51849eaf3132cd4d30d , and here's it in master:
https://github.com/NixOS/nixpkgs/blob/84e8005e4dab135215ddab5f4e7d85f1efafea43/pkgs/development/python-modules/pkgconfig/default.nix#L21

2.) This snippet form our docs about `propagatedNativeBuildInputs`:

---

The propagated equivalent of `nativeBuildInputs`. This would be called `depsBuildHostPropagated` but for historical continuity. For example, if package `Y` has `propagatedNativeBuildInputs = [X]`, and package `Z` has `buildInputs = [Y]`, then package `Z` will be built as if it included package `X` in its `nativeBuildInputs`. If instead, package `Z` has `nativeBuildInputs = [Y]`, then `Z` will be built as if it included `X` in the `depsBuildBuild` of package `Z`, because of the sum of the two `-1` host offsets.

---

So what we want, probably, is for `pkg-config` to end up as a `nativeBuildInput` of packages that use it as a dependency (even if the tool is found, getting these levels "right" is important for how various search paths are put together/plumbed).

From the above language, we see that this only happens when `pkgconfig` is in `buildInputs` (since `pkg-config` is in `propagatedNativeBuildInputs`).

----

## What to do?

1) Put `pkgconfig` back into `buildInputs` everywhere.  This is maybe wrong in principle and maybe in practice, but also worked previously and AFAIK hasn't caused issues.  Someone more familiar may know why this is a bad idea.

2) I think we could put `pkg-config` in `propagatedBuildInputs` instead -- those get propagated to the same 'level' as the package itself IIRC, and so if we want `pkgconfig` to be a `nativeBuildInput` and for that to bring `pkg-config` to `nativeBuildInputs` then this should work.  It may change some things, like how it behaves when `pkgconfig` is a `buildInput` (esp `propagatedBuildInput`) particularly when cross-compiling.  I haven't checked/investigated/thought it through yet.

---

Anyway given these breakages wanted to at least get folks looking at this issue and maybe we can come up with a fix + understanding :).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171146
