From: "Yestin L. Harrison" <yestin@ylh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipython: fix on darwin
Date: Thu, 24 Feb 2022 01:38:12 +0000
Message-ID: <161603.patch.27691d7ef196@nixpkgs.nixlore.dev>
In-Reply-To: <161603@nixpkgs.nixlore.dev>
References: <161603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161603/commits/27691d7ef196de86595b4e7b895ee1d9244b378e
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clipboard test tries to call out to pb{paste,copy} (impure darwin deps)
---
 pkgs/development/python-modules/ipython/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index cee9868cfacb..830891963a49 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -76,6 +76,8 @@ buildPythonPackage rec {
     testpath
   ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [ "clipboard" ];
+
   meta = with lib; {
     description = "IPython: Productive Interactive Computing";
     homepage = "http://ipython.org/";
