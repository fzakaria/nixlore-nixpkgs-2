From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit ignore deepClone and does a shallow clone anyway
Date: Fri, 01 Jul 2022 10:05:29 +0000
Message-ID: <179788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179788
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #130040 `deepClone = true;` (for `fetchgit` and `fetchFromGitHub`) and `nix-prefetch-git --deepClone` don't work anymore.
ie, when running
```sh
cat $(nix-prefetch-git --quiet --deepClone --leave-dotGit https://github.com/NixOS/rfcs 220af8e4f171425d168334f07163ea3db2eb8161 | jq -r .path)/.git/shallow
```
Actual result : 
```
220af8e4f171425d168334f07163ea3db2eb8161
```
Expected:
```
cat: /nix/store/h1rfypna3gfbxnkhza30yjd792wr0id5-rfcs-220af8e/.git/shallow: No such file or directory
```

Reverting #130040 fix the issue, but the optimization should be kept when `deepClone` is not used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179788
