From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need a way to omit `-isystem` flags from cc-wrapper for development builds
Date: Wed, 07 Sep 2022 18:20:56 +0000
Message-ID: <190163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190163
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the issue

Currently, the cc-wrapper will add `-isystem ${foo}` for each buildInput `foo`:
https://github.com/NixOS/nixpkgs/blob/0446732359536566de33d8893bd4c682174e31e2/pkgs/build-support/cc-wrapper/setup-hook.sh#L66-L86

This is preferable inside nixpkgs to reduce maintenance burden and supplement isolation on systems running without sandboxing. However this has side effects when using `stdenv` to do software development, e.g. one accidentally produces a build configuration that doesn't incorporate all needed include paths.

### Expected behavior
An elegant solution should exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190163
