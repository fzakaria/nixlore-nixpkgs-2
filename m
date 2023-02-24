From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gcc: rename enablePlugin to enablePlugins
Date: Fri, 24 Feb 2023 07:08:41 +0000
Message-ID: <217978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes (to prevent merge conflicts):

- https://github.com/NixOS/nixpkgs/pull/217977

###### Description of changes

This commit implements @SuperSandro2000's suggestion that `enablePlugins` is a better name for this option:

  https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1113597885

This makes a lot of sense.  The option does not enable one specific plugin, and in fact does not necessarily enable *all* plugins either.  Rather, it enables the general infrastructure for gcc plugins.

For example, you can combine `--enable-plugins` with `--disable-libcc1` (which is the GDB plugin).

Cc: @trofi @SuperSandro2000

###### Things done

- Built on platform(s)
  - [x] no eval change (`nix-instantiate -A stdenv`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217978
base-commit: ac79516061d6fdcf8c32aafa8a3e48ac377ae33e
