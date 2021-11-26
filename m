From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv/generic: Add defensive coding pragmas
Date: Fri, 26 Nov 2021 01:38:51 +0000
Message-ID: <147448.patch.f3af3aa78237@nixpkgs.nixlore.dev>
In-Reply-To: <147448@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448/commits/f3af3aa782374b5e030101a98642a9513313881c
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/builder.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index fffe381e0656..4a298399e957 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -1,3 +1,5 @@
+set -o errexit -o nounset
+
 export PATH=
 for i in $initialPath; do
     if [ "$i" = / ]; then i=; fi
