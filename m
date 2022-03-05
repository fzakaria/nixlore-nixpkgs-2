From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tshark: alias to wireshark-cli
Date: Sat, 05 Mar 2022 23:48:32 +0000
Message-ID: <162940.patch.522684cb184c@nixpkgs.nixlore.dev>
In-Reply-To: <162940@nixpkgs.nixlore.dev>
References: <162940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162940/commits/522684cb184c14a7c5f041ab94f03338e98bdc51
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tshark alias got removed in https://github.com/NixOS/nixpkgs/pull/161146.
To have a longstanding alias, it was recommended to add it next to the
attribute.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 575ca2a4c020..f900dcf73337 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25792,6 +25792,7 @@ with pkgs;
   };
   wireshark-qt = wireshark;
 
+  tshark = wireshark-cli;
   wireshark-cli = wireshark.override {
     withQt = false;
     libpcap = libpcap.override { withBluez = stdenv.isLinux; };
