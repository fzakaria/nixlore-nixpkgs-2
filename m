From: "DolceTriade" <DolceTriade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel doesn't include diff
Date: Thu, 17 Aug 2023 23:54:13 +0000
Message-ID: <249846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249846
X-GitHub-Login: DolceTriade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nix's version of bazel has custom patches to make bazel more hermetic when used with nix. One of those is limiting the default
environment of Bash: https://github.com/NixOS/nixpkgs/blob/52042e1e9b1fb43a80d261e157cd6894aa1f88f2/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix#L111-L123

However, this default environment is insufficient because lots of programs rely on `diff` being in the path like buildifier, golangci-lint, and other things since golang diff implementations aren't very good.

Ideally we'd include "diffutils" as part of this list for rules that assume the presence of "diff" and don't allow nice knobs to configure otherwise.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up workspace with https://github.com/bazelbuild/buildtools/blob/1ccdfb63abbc0b7d51effa67a9b766d0d1c5b4cb/buildifier/buildifier.bzl#L43
2. Set `--incompatible_strict_action_env`
3. Try to run the test.

It will complain about missing "diff"
### Expected behavior
Expected to find diff.

### Notify maintainers
@layus @uri-canva

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249846
