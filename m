From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: add `definitionsWithLocations` to evaluated options
Date: Mon, 05 Sep 2022 10:19:40 +0000
Message-ID: <189836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189836
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
This attr provides the location of each definition.

This is particularly useful for introspecting options of type `attrsOf`.
E.g., it allows finding the location of a systemd service definition by parsing `options.systemd.services.definitionsWithLocations`.

#### Discussion
I've often needed to access the location of a specific definition, for debugging or for implementing NixOS tooling.
This info is readily available and is already part of the external module interface (param `defs` in `type.merge`), so we should also add it to evaluated options.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189836
base-commit: 4c1f1c5853ad53ab836bfc8a68b40ab32b48f67d
