From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] Hardcode date
Date: Tue, 07 Feb 2023 17:08:18 +0000
Message-ID: <215158.patch.d524bdfdacce@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/d524bdfdacce2375dd10e782fc0dee8656b584c6
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/default.nix        | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 870f44883982..ecd4ed07a82d 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -47,25 +47,14 @@ let
       inherit src;
 
       postPatch =
-        let
-          inherit (builtins) substring;
-          year = substring 0 4 version;
-          month = substring 4 2 version;
-          day = substring 6 2 version;
-          hour = substring 8 2 version;
-          minute = substring 10 2 version;
-          date = "${year}-${month}-${day}T${hour}:${minute}+0000";
-          abbrevHash = substring 0 12 commitHash;
-        in
         ''
-          vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "${date}")
           vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
           for vmVersionFile in $vmVersionFiles; do
             substituteInPlace "$vmVersionFile" \
-              --replace "\$Date\$" "\$Date: ''${vmVersionDate} \$" \
+              --replace "\$Date\$" "\$Date: Thu Jan 1 00:00:00 1970 +0000 \$" \
               --replace "\$URL\$" "\$URL: ${src.url} \$" \
               --replace "\$Rev\$" "\$Rev: ${version} \$" \
-              --replace "\$CommitHash\$" "\$CommitHash: ${abbrevHash} \$"
+              --replace "\$CommitHash\$" "\$CommitHash: ${builtins.substring 0 12 commitHash} \$"
           done
           patchShebangs --build ./building/${platformDir} scripts
           substituteInPlace ./platforms/unix/config/mkmf \
