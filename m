From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Tue, 17 Nov 2020 10:17:06 +0000
Message-ID: <103997.c728831570@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-728831570
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this just about making `pname` and `name` discoverable, or also about making them easily overridable?

@xaverdh This is just about making the technical change to _use_ `pname` and stop using `name`. For more sophisticated changes, a separate issue would be better.

> Its a common pattern for packages to e.g. bind pname + version with a `let`, then define `name` in terms of that

This pattern still counts as the old (bad) pattern, for the new (good) pattern one has to give `pname` and `version` attributes directly to `mkDerivation`. I'll write that into the issue description.

> I guess one can just pass `name` _in addition_ to `pname` and `version` to `mkDerivation`. Is that acceptable?

I don't thinks so, or at least I haven't seen that done.

I believe the most common pattern to re-use versions e.g. in `src` is

```
mkDerivation rec {
  pname = "mypackage";
  version = "1.2.3";

  src = {
    ... expression using `version` variable here ...
  };
}
```
