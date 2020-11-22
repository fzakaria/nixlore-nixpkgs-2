From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghostscript: fix broken rpath on Darwin
Date: Sun, 22 Nov 2020 12:39:46 +0000
Message-ID: <104593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104593
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic library name on Darwin contains only 'maj.min' eg "9.53";
the build however used $version to set rpath;
this broke on 2029ca37 when $version went from "9.52" to "9.53.3".

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104593
base-commit: 3716bb5e6cc562aa4a9c1b66463ac950e961d009
