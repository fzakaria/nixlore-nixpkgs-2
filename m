From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `isStatic` has no non-function representation, but `nix-env --meta` assumes one exists
Date: Fri, 27 Jan 2023 09:37:48 +0000
Message-ID: <212925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212925
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on this bug.  First reported [here](https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1406185236).

The root cause of the problem is that there is no "pattern" (see `lib/system/inspect.nix`) representation for `isStatic`.  It is special, unlike all the other platform predicates.  It is this way because `pkgsStatic` exists, and because

```
stdenv.hostPlatform.config == pkgsStatic.stdenv.hostPlatform.config
```

... in other words, "static-ness" is not represented in the `gnu-config` triple for a platform.

Right now we try to pretend that you can reconstruct all the pattern-representable aspects of a `hostPlatform` from its `config`.  That isn't really true, because of `isStatic` and `useLLVM`, and it's getting more untrue as time goes on.  The long-term solution is to stop pretending.

I have a possible short-term fix that I'm testing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212925
