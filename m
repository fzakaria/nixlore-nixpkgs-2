From: "Ash" <ext0l@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gajim: strictDeps = false
Date: Fri, 30 Oct 2020 09:01:15 +0000
Message-ID: <102141.patch.1ff7c68a0b37@nixpkgs.nixlore.dev>
In-Reply-To: <102141@nixpkgs.nixlore.dev>
References: <102141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102141/commits/1ff7c68a0b3703fa729052c63fc221dc16a4d925
X-GitHub-Login: deifactor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this it doesn't find GSettings schemas, which causes it to crash when (for example) you try to change your avatar.
---
 .../networking/instant-messengers/gajim/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index 2ee017dfdbaf..5df30b4b39e2 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -59,6 +59,9 @@ python3.pkgs.buildPythonApplication rec {
       --config-file=${dbus.daemon}/share/dbus-1/session.conf \
       ${python3.interpreter} setup.py test
   '';
+  
+  # necessary for wrapGAppsHook
+  strictDeps = false;
 
   meta = {
     homepage = "http://gajim.org/";
