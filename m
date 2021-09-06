From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3-msrplib: init at 0.21.1
Date: Mon, 06 Sep 2021 19:13:12 +0000
Message-ID: <136924.patch.afd65bdc6213@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924/commits/afd65bdc6213147547523374d83c11d3f30346dd
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python3-msrplib/default.nix               | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-msrplib/default.nix

diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
new file mode 100644
index 000000000000..b1ffd5d0e0aa
--- /dev/null
+++ b/pkgs/development/python-modules/python3-msrplib/default.nix
@@ -0,0 +1,48 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, python3-application
+, python3-gnutls, python3-eventlib, twisted, zope_interface }:
+
+buildPythonPackage rec {
+  pname = "python3-msrplib";
+  version = "0.21.1";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-msrplib";
+    rev = "5bd069620d436d5a65e1c369e43cc6b88857fb9e";
+    sha256 = "sha256-z0gF/oQW/h3qiCL1cFWBPK7JYzLCNAD7/dg7HfY4rig=";
+  };
+
+  disabled = !isPy3k;
+
+  propagatedBuildInputs = [ python3-application python3-gnutls python3-eventlib twisted zope_interface ];
+
+  buildInputs = [ ];
+
+  meta = with lib; {
+    description = "Message Session Relay Protocol (MSRP)";
+    homepage = "https://github.com/AGProjects/python3-msrplib";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      Message Session Relay Protocol (MSRP) is a protocol for transmitting a
+      series of related instant messages in the context of a session. Message
+      sessions are treated like any other media stream when set up via a
+      rendezvous or session creation protocol such as the Session Initiation
+      Protocol (SIP).
+
+      A series of related instant messages between two or more parties can be
+      viewed as part of a "message session", that is, a conversational exchange of
+      messages with a definite beginning and end. This is in contrast to
+      individual messages each sent independently. Messaging schemes that track
+      only individual messages can be described as "page-mode" messaging, whereas
+      messaging that is part of a "session" with a definite start and end is
+      called "session-mode" messaging.
+
+      Page-mode messaging is enabled in SIP via the SIP MESSAGE method, as defined
+      in RFC 3428. Session-mode messaging has a number of benefits over page-mode
+      messaging, however, such as explicit rendezvous, tighter integration with
+      other media-types, direct client-to-client operation, and brokered privacy
+      and security.
+    '';
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05693a9a4f48..ec491fd2b6c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7156,6 +7156,8 @@ in {
 
   python3-gnutls = callPackage ../development/python-modules/python3-gnutls { };
 
+  python3-msrplib = callPackage ../development/python-modules/python3-msrplib { };
+
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
   python-awair = callPackage ../development/python-modules/python-awair { };
