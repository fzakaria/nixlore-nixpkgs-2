From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patch-shebangs breaks in scripts using `set -u`
Date: Sat, 05 Aug 2023 22:21:09 +0000
Message-ID: <247410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247410
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripts in any sort of “strict mode” run into an issue with `wrapProgram`, similar to what is fixed by #207203.

If a script using `set -u` (or `set -o nounset`) uses `wrapProgram`, it will fail with the following error:

> /nix/store/…-make-shell-wrapper-hook/nix-support/setup-hook: line 185: flagsBefore: unbound variable

My workaround for now has been to run it in a subshell:
```bash
( # NB: wrapProgram uses -z instead of -v to check for unset vars
  set +u
  wrapProgram …
)
```
but ideally `source`d files would be robust to shell options.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247410
