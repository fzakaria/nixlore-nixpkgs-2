From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nix-prefetch-docker: Ensure TMPDIR
Date: Mon, 13 Feb 2023 17:12:31 +0000
Message-ID: <216188.patch.f9dea86f2da4@nixpkgs.nixlore.dev>
In-Reply-To: <216188@nixpkgs.nixlore.dev>
References: <216188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216188/commits/f9dea86f2da482b8eef8496eb4cf4154188f858f
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have one and `--tmpdir ""` can't be right.

If this leads to problems, make `--tmpdir` optional.
---
 pkgs/build-support/docker/nix-prefetch-docker | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
index a07eb9e6130f..6d8d3616f63b 100755
--- a/pkgs/build-support/docker/nix-prefetch-docker
+++ b/pkgs/build-support/docker/nix-prefetch-docker
@@ -2,6 +2,8 @@
 
 set -e -o pipefail
 
+TMPDIR=${TMPDIR:-/tmp}
+
 os=
 arch=
 imageName=
