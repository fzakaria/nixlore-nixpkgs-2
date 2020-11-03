From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/37] claws-mail: fix eval
Date: Tue, 03 Nov 2020 11:05:36 +0000
Message-ID: <102613.patch.cf3023331492@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/cf3023331492440634b4c501e9abef946bcf3976
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/claws-mail/default.nix             | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index 900f7c072566..d68738621b4e 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ autoreconfHook pkgconfig wrapGAppsHook python.pkgs.wrapPython ];
-  requiredPythonModules = with python.pkgs; [ python ] ++ optionals enablePluginPython [ pygtk pygobject2 ];
+  requiredPythonModules = with python.pkgs; computeRequiredPythonModules ([ python ] ++ optionals enablePluginPython [ pygtk pygobject2 ]);
 
   buildInputs =
     [ curl dbus dbus-glib gtk2 gnutls gsettings-desktop-schemas
@@ -95,8 +95,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  requiredPythonModules = with python.pkgs; [ pygobject2 pygtk ];
-
   preFixup = ''
     buildPythonPath "$out $requiredPythonModules"
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share" --prefix PYTHONPATH : "$program_PYTHONPATH")
