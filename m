From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/multiple-output: codify convention co-installable doc outputs
Date: Tue, 31 May 2022 21:56:11 +0000
Message-ID: <175650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175650
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change to NixPkgs manual is prompted by discussions that happened is
multiple pull requests about whether to install documentation into
`share/doc/$pname`(as it is usually done with conventional package managers) or
into `/share/doc/$name` that allows co-installing documentation of multiple
versions in single Nix profile.

Right now manual does not state policy about correct way to install
documentation.

I suggest codifying $name location, since it has clear usability advantage and,
as far as I can tell, no disadvantages at all (except paths being slightly
longer).

Should there be consensus on this approach, I volunteer to patch stdenv fixup
phase (or, alternatively, introduce another fixup hook for more gradual
migration) to do equivalent of following:

```
if [[ -e $doc/share/$pname ]] && ! [[ -e $doc/share/$name ]] ; then
	mv $doc/share/$pname $doc/share/$name
fi
```

Suggestions to wording are welcome.

https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884366295
https://github.com/NixOS/nixpkgs/pull/173325#discussion_r874739676

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175650
base-commit: 4c2de44d1e76cf29b4db1e383a33688c8954d419
