From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Mon, 21 Jun 2021 14:08:03 +0000
Message-ID: <127678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements the same behaviour as --prefix and --suffix but it will
not add the same value a second time.

Example usage:

$ makeWrapper $PWD/wrapped $PWD/wrapper --prefix-dedup VAR : abc

$ ./wrapper
Value is abc

$ VAR=aaaa ./wrapper
Value is abc:aaaa

$ VAR=abc ./wrapper
Value is abc

$ VAR=foo:abc ./wrapper
Value is abc:foo

The last example shows how the prefixed value is always put at the
beginning, even when the variable from the outside environment puts it
at the end.

###### Motivation for this change

Permanent fix for breakage introduced by #125405

###### Things done

The commit message explains what I did to test this.

cc @symphorien @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127678
base-commit: b7666646457ee97b8914a88c78e1ee202bb8e833
