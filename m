From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: stdenv.lib -> lib
Date: Fri, 15 Jan 2021 14:52:29 +0000
Message-ID: <109455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109455
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Part of #108938.

I wasn't doing sed with `/g`, so here's the fix. Proof:

```
$ rg 'stdenv\.lib' pkgs/applications | wc -l
0
$ rg 'stdenv\.lib' pkgs/desktops | wc -l
0
$ rg 'stdenv\.lib' pkgs/data | wc -l
0
$ rg 'stdenv\.lib' pkgs/desktops | wc -l
0
$ rg 'stdenv\.lib' pkgs/games | wc -l
0
$ rg 'stdenv\.lib' pkgs/misc | wc -l
0
$ rg 'stdenv\.lib' pkgs/shells | wc -l
0
$ rg 'stdenv\.lib' pkgs/tools | wc -l
0
$ rg 'stdenv\.lib' pkgs/top-level | wc -l
0
```

I have not performed the change to pkgs/development which has over 30K occurrences of stdenv.lib
```
$ rg 'stdenv\.lib' pkgs/development | wc -l
30598
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109455
base-commit: c2462bb3914a24c37a479665ff1888af73382a70
