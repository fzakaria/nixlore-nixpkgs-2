From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-22.11] android-ndk: allow -no-pie
Date: Sat, 04 Mar 2023 06:02:38 +0000
Message-ID: <219453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219453
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We add -pie if we don't find -shared in the arguments. However this does not work in the presense of @response files.  We also do not respect -no-pie, and add -pie regardless. This improves the argument parsing, and allows to prevent the forced -pie flag.

(cherry picked from commit bd4cdf346c0e43f56b1055fc649b9e9987acd601)

See #216956

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219453
base-commit: b65d5650628bdba206410b1427009b6fa86caccd
