From: "kinnison" <kinnison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2022-04-11 -> 2022-05-02
Date: Wed, 04 May 2022 18:35:17 +0000
Message-ID: <171464.c1117674464@nixpkgs.nixlore.dev>
In-Reply-To: <171464@nixpkgs.nixlore.dev>
References: <171464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171464#issuecomment-1117674464
X-GitHub-Login: kinnison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason `update.sh` was breaking is that the repo has moved from `https://github.com/rust-analyzer/rust-analyzer` to `https://github.com/rust-lang/rust-analyzer`

```patch
diff --git a/pkgs/development/tools/rust/rust-analyzer/update.sh b/pkgs/development/tools/rust/rust-analyzer/update.sh
index 000a728a2b2..36c3fd3941b 100755
--- a/pkgs/development/tools/rust/rust-analyzer/update.sh
+++ b/pkgs/development/tools/rust/rust-analyzer/update.sh
@@ -3,7 +3,7 @@
 # shellcheck shell=bash
 set -euo pipefail
 cd "$(dirname "$0")"
-owner=rust-analyzer
+owner=rust-lang
 repo=rust-analyzer
 nixpkgs=../../../../..
```

Should fix that
