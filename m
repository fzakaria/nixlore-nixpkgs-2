From: "Eliza Velasquez" <4576666+elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anki-bin: fix SSL errors in certain addons
Date: Tue, 04 Oct 2022 02:06:55 +0000
Message-ID: <194335.patch.2b949792b7bc@nixpkgs.nixlore.dev>
In-Reply-To: <194335@nixpkgs.nixlore.dev>
References: <194335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194335/commits/2b949792b7bc035435e9bc873c28c9602599df26
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the Anki addons I've used [1] encounters SSL cert verification
errors when ran on NixOS. The issue seems to be an interaction between
the URL request library the addon uses and the state of the FHS
environment.

Exporting `SSL_CERT_FILE` to point to the /etc-wide SSL file seems to
fix the issue. This seems to me on the surface to be a very non-nix way
of approaching the issue, however, ca.nix [2] seemingly implies to me
that this usage is OK and expected by certain software.

[1] https://ankiweb.net/shared/info/858591644
[2] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/ca.nix
---
 pkgs/games/anki/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index 45ec432dc7ba..a124dd9d40fd 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -58,6 +58,7 @@ if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
   targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
 
   runScript = writeShellScript "anki-wrapper.sh" ''
+    export SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt
     exec ${unpacked}/bin/anki
   '';
 
