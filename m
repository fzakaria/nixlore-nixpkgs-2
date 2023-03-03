From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] microsoft-edge: Add type hint for function parameters in update script
Date: Fri, 03 Mar 2023 19:51:26 +0000
Message-ID: <219395.patch.0f92f2848c96@nixpkgs.nixlore.dev>
In-Reply-To: <219395@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395/commits/0f92f2848c96cec0146ec994b7182125f5f82510
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/microsoft-edge/update.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
index c8456065e581..a5e54e7c7acd 100755
--- a/pkgs/applications/networking/browsers/microsoft-edge/update.py
+++ b/pkgs/applications/networking/browsers/microsoft-edge/update.py
@@ -17,7 +17,7 @@ def packages():
     return data
 
 
-def latest_packages(packages):
+def latest_packages(packages: bytes):
     latest_packages: dict[str, Packages] = {}
     for package in Packages.iter_paragraphs(packages, use_apt_pkg=False):
         name: str = package['Package']
@@ -33,7 +33,7 @@ def latest_packages(packages):
     return latest_packages
 
 
-def nix_expressions(latest):
+def nix_expressions(latest: dict[str, Packages]):
     channel_strs: list[str] = []
     for channel, package in latest.items():
         print(f"Processing {channel} {package['Version']}")
