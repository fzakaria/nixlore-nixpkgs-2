From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Wed, 16 Mar 2022 20:59:02 +0000
Message-ID: <156533.c1069626599@nixpkgs.nixlore.dev>
In-Reply-To: <156533@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#issuecomment-1069626599
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden Yes, while this was already valid, it can now be mixed with "top-level" options like

```
{
  options.boot.systemd.units.foo = mkOption { };
}
```

This was not allowed to coexist with your example.
So the refactoring you want to do has become less risky and possible to do incrementally, without having to migrate all options to the submodule at once.
