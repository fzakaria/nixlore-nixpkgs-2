From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbterm: fix cross compilation
Date: Wed, 21 Jun 2023 08:56:43 +0000
Message-ID: <238920.patch.2b954e90d3dd@nixpkgs.nixlore.dev>
In-Reply-To: <238920@nixpkgs.nixlore.dev>
References: <238920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238920/commits/2b954e90d3dd61c1fce6737ec2cbde876da492df
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fbterm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/fbterm/default.nix b/pkgs/os-specific/linux/fbterm/default.nix
index 9e89ad555317..f762eca36beb 100644
--- a/pkgs/os-specific/linux/fbterm/default.nix
+++ b/pkgs/os-specific/linux/fbterm/default.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
+  makeFlags = [
+    "AR:=$(AR)"
+  ];
+
   # preConfigure = ''
   #   sed -e '/ifdef SYS_signalfd/atypedef long long loff_t;' -i src/fbterm.cpp
   #   sed -e '/install-exec-hook:/,/^[^\t]/{d}; /.NOEXPORT/iinstall-exec-hook:\
