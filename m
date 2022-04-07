From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: toml format test broken after staging-next
Date: Thu, 07 Apr 2022 10:41:52 +0000
Message-ID: <167681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167681
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The problem seems to be that `json2toml` no longer generates empty tables if they only have sub-tables and no other values:

```
--- /nix/store/abj1nld28vhb70fnr4c9njlqjjkp8zxk-expected        1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/qpr7arq1xgl13skbic7cvll61i63bbi5-test-format-file        1970-01-01 00:00:01.000000000 +0000
@@ -7,8 +7,5 @@

 [attrs]
 foo = "foo"
-
-[level1]
-[level1.level2]
 [level1.level2.level3]
 level4 = "deep"
```

392eb5a52678f26bffe86798714c454334ba920c seems to be a likely culprit, but I haven't tried to bisect the issue yet.

The simplest fix would be to accept this behavior, but I think it's at least worth a discussion beforehand.

cc @mweinelt @infinisil 

### Steps To Reproduce

`nix-build -A tests.pkgs-lib`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167681
