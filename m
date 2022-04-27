From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 08:13:15 +0000
Message-ID: <170583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A straightforward piece of plumbing to safely inject Nix variables into shell scripts:

```nix
''
  ${lib.toShellVars { inherit foo bar; }}
  cmd "$foo" --bar "$bar"
''
```

See https://github.com/NixOS/nixpkgs/pull/164163#discussion_r858527297 for some motivation (although I would hope this is self-motivating). Metaprogramming is such a core aspect of Nix that I'd almost expect this to be a built-in language feature.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170583
base-commit: c3dabb43e3e45a0ca7dab0836d52282f7e251555
