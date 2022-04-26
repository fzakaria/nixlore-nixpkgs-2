From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warn/prevent version bumps without hash updates
Date: Tue, 26 Apr 2022 01:25:18 +0000
Message-ID: <170350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170350
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I build all my own packages (`--option trusted-substituters ""`), "nixtoo" style.  Most of the time I don't even use cachix for FODs (`--option substituters ""`).  I wish more people did this, clearly I don't have much company.

I've been running into a surprising number of hash mismatches, like #170349.

Most of these are due to version-bump commits that change the version but don't update the hash.  Since everybody else is pulling from cachix, and cachix already has the old source code with the old hash, and is happy to serve it to people asking for the new source code with the old hash, I'm the only one that notices.

Everybody else is actually running old versions of software when they think they're running new versions!

This is pretty crazy.  We really need a way to catch this kind of mistake automatically.  It's far more prevalent than you think.

Here's one idea: require that if an FOD has the same output-hash as an FOD already in the store (or drawn from a substituter), then they must have the same `${pname}-${version}`; else abort with an error message.  There's probably a better way to do this.  But it is a problem that needs to get fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170350
