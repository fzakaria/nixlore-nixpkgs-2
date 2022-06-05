From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcc: Split manuals into own output
Date: Sun, 05 Jun 2022 10:55:02 +0000
Message-ID: <176370.patch.8e480d2f452e@nixpkgs.nixlore.dev>
In-Reply-To: <176370@nixpkgs.nixlore.dev>
References: <176370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176370/commits/8e480d2f452e33ced3c177287c60b98cc4126cd8
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should avoid manual cache/database rebuilds whenever tools alone
change.

Our bpftrace does the same already.
---
 pkgs/os-specific/linux/bcc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
index d6e4b059088d..ab3e2232852b 100644
--- a/pkgs/os-specific/linux/bcc/default.nix
+++ b/pkgs/os-specific/linux/bcc/default.nix
@@ -77,6 +77,8 @@ python.pkgs.buildPythonApplication rec {
     wrapPythonProgramsIn "$out/share/bcc/tools" "$out $pythonPath"
   '';
 
+  outputs = [ "out" "man" ];
+
   passthru.tests = {
     bpf = nixosTests.bpf;
   };
