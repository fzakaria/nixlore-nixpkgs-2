From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME System Monitor cannot kill a process owned by root
Date: Tue, 09 Aug 2022 10:11:06 +0000
Message-ID: <185764.c1209184260@nixpkgs.nixlore.dev>
In-Reply-To: <185764@nixpkgs.nixlore.dev>
References: <185764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185764#issuecomment-1209184260
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible fix:
```diff
diff --git a/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix b/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
index 5d24a23e411..e6eaf8e36ec 100644
--- a/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
     sha256 = "EyOdIgMiAaIr0pgzxXW2hIFnANLeFooVMCI1d8XAddw=";
   };

+  postPatch = ''
+    substituteInPlace src/gsm_pkexec.cpp \
+      --replace /usr/bin/pkexec /run/wrappers/bin/pkexec
+  '';
+
   nativeBuildInputs = [
     pkg-config
     gettext
```
