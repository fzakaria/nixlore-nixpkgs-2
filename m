From: "Alexander Sieg" <alexander.sieg@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: fix email notifications
Date: Wed, 18 Jan 2023 15:59:14 +0000
Message-ID: <211417.patch.f00a7e7e27ab@nixpkgs.nixlore.dev>
In-Reply-To: <211417@nixpkgs.nixlore.dev>
References: <211417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211417/commits/f00a7e7e27ab980c91f04aa7e276b3fbe64242d8
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outline needs it's mail template at public/email relative to this
working directory.

https://github.com/outline/outline/blob/e3db7455b33252e35b17a5c3520b21194b2b968f/server/emails/mailer.tsx#L87
---
 pkgs/servers/web-apps/outline/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
index 0f80c3f4276a..259040cfedec 100644
--- a/pkgs/servers/web-apps/outline/default.nix
+++ b/pkgs/servers/web-apps/outline/default.nix
@@ -56,7 +56,12 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/bin $out/share/outline
-    mv public node_modules build $out/share/outline/
+    mv node_modules build $out/share/outline/
+    # On NixOS the WorkingDirectory is set to the build directory, as
+    # this contains files needed in the onboarding process. This folder
+    # must also contain the `public` folder for mail notifications to
+    # work, as it contains the mail templates.
+    mv public $out/share/outline/build
 
     node_modules=$out/share/outline/node_modules
     build=$out/share/outline/build
