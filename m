From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: keep every element of tclWrapperArgs
Date: Sun, 13 Dec 2026 22:18:42 +0000
Message-ID: <602086.patch.aca0a42fd604@nixpkgs.nixlore.dev>
In-Reply-To: <602086@nixpkgs.nixlore.dev>
References: <602086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602086/commits/aca0a42fd6045ba9003f1c46ae4bcd3345e715ae
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/interpreters/tcl/tcl-package-hook.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/tcl-package-hook.sh b/pkgs/development/interpreters/tcl/tcl-package-hook.sh
index b1c89f8dacf2..1461311ca9e4 100644
--- a/pkgs/development/interpreters/tcl/tcl-package-hook.sh
+++ b/pkgs/development/interpreters/tcl/tcl-package-hook.sh
@@ -2,7 +2,10 @@
 # * wrap any installed executables with a wrapper that configures TCLLIBPATH
 # * write a setup hook that extends the TCLLIBPATH of any anti-dependencies
 
-tclWrapperArgs=( ${tclWrapperArgs-} )
+declare -a _tclWrapperArgs=()
+concatTo _tclWrapperArgs tclWrapperArgs
+tclWrapperArgs=("${_tclWrapperArgs[@]}")
+unset _tclWrapperArgs
 
 # Add a directory to TCLLIBPATH, provided that it exists
 _addToTclLibPath() {
