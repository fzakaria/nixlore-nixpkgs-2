From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassxc: Wrap once
Date: Sat, 28 May 2022 10:14:19 +0000
Message-ID: <175104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175104
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Qt *and* GTK means both wrapper hooks kick in, so avoid automatic
GTK wrapping and merge arguments into Qt ones as usual.

Duplicate wrapping must be avoided as it breaks the program's basename,
e.g. `argv[0]` ends up with ".keepassxc-wrapped" rather than
"keepassxc" as basename.

This fixes all three ELF executables (there is `-cli` and `-proxy`).

@jonafato @turlon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175104
base-commit: d38af036862ac90eaf5d838334cd9f29a69c0820
