From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Tue, 17 Nov 2020 09:58:51 +0000
Message-ID: <103997.c728820802@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-728820802
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped for package explicitly that explicitly set `name = ${pname}-${version}` and tried to fix them.
The following question arose:

Is this just about making `pname` and `name` discoverable, or also about making them easily overridable?

Its a common pattern for packages to e.g. bind pname + version with a `let`, then define `name` in terms of that (also in the `let` binding), propagate `name` to `mkDerivation`, but also use it elsewhere e.g. in the `src` part.
Even if the package passes a recursive set to `mkDerivation` (there is no way to access the `name` if its not bound "statically" in the recursive set, right?), the only way I can see to properly make this overridable is by manually writing down a fixpoint.
So something like
```
let res = mkDerivation {
  pname = [...];
  version = [...];
  src = [...]${res.name}[...]
} in res
```

Would be nice if recursive sets had a kind of `self` attribute..

**edit:** I guess one can just pass `name` *in addition* to `pname` and `version` to `mkDerivation`. Is that acceptable?
