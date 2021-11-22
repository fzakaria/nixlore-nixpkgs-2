From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_neard:_0.16_=E2=86=92_0.18?=
Date: Mon, 22 Nov 2021 15:09:31 +0000
Message-ID: <147005.c975623950@nixpkgs.nixlore.dev>
In-Reply-To: <147005@nixpkgs.nixlore.dev>
References: <147005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147005#issuecomment-975623950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure is still contaminated by `dev` outputs (e.g. `expat.dev`). This appears to be caused by `pygtk` not having split outputs but when I apply the following patch:
```patch
From d0975b6089fda320ecee12dfcfe59614d8465617 Mon Sep 17 00:00:00 2001
From: Jan Tojnar <jtojnar@gmail.com>
Date: Mon, 22 Nov 2021 15:55:48 +0100
Subject: [PATCH] python2.pkgs.pygtk: split dev output

Otherwise propagated dev dependencies will be picked up by wrapPythonPrograms into PATH (e.g. in neard).
---
 pkgs/development/python-modules/pygtk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygtk/default.nix b/pkgs/development/python-modules/pygtk/default.nix
index 938b55630c0..4503f0880cc 100644
--- a/pkgs/development/python-modules/pygtk/default.nix
+++ b/pkgs/development/python-modules/pygtk/default.nix
@@ -5,6 +5,8 @@ buildPythonPackage rec {
   pname = "pygtk";
   version = "2.24.0";
 
+  outputs = [ "out" "dev" ];
+
   disabled = isPy3k;
 
   src = fetchurl {
-- 
2.33.1
```
`wrapPythonPrograms` will no longer pick up the necessary propagated dependencies like `pycairo`, causing `${neard}/lib/neard/neard-ui.py` to fail to start.
