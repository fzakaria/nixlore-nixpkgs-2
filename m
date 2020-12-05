From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpsd: 3.16 -> 3.21
Date: Sat, 05 Dec 2020 20:11:04 +0000
Message-ID: <105835.r545646507@nixpkgs.nixlore.dev>
In-Reply-To: <105835@nixpkgs.nixlore.dev>
References: <105835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105835#pullrequestreview-545646507
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested direwolf on Linux, including gpsd functionality, with no issues. However, one thing your edit dropped was the ability of the desktop file to launch direwolf in the preferred terminal rather than xterm. I'd made that change because xterm was not installed by default on NixOS. The `Terminal=true` option seems to work for launching console applications in the default terminal, at least under GNOME Shell. Here's a diff that will add it back in:

```diff 
diff --git a/pkgs/applications/radio/direwolf/default.nix b/pkgs/applications/radio/direwolf/default.nix
index af4148c03ca..321b103c7f7 100644
--- a/pkgs/applications/radio/direwolf/default.nix
+++ b/pkgs/applications/radio/direwolf/default.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
       --replace /opt/local/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt
     substituteInPlace scripts/dwespeak.sh \
       --replace espeak ${espeak}/bin/espeak
+    substituteInPlace cmake/cpack/direwolf.desktop.in \
+      --replace 'Terminal=false' 'Terminal=true' \
+      --replace 'Exec=@APPLICATION_DESKTOP_EXEC@' 'Exec=direwolf' \
   '';
 
   meta = {
```
