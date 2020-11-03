From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/37] claws-mail-gtk3: fix eval
Date: Tue, 03 Nov 2020 11:05:38 +0000
Message-ID: <102613.patch.3be4af6fc044@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/3be4af6fc0447ba9bf82d4bcaaf47c2bc99047fa
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix b/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix
index ff9c641eac5f..578a674fe078 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/gtk3.nix
@@ -97,8 +97,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  requiredPythonModules = with python.pkgs; [ pygobject2 pygtk ];
-
   preFixup = ''
     buildPythonPath "$out $requiredPythonModules"
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share" --prefix PYTHONPATH : "$program_PYTHONPATH")
