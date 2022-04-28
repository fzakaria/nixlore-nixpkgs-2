From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prosody: 0.11.13 -> 0.12.0
Date: Thu, 28 Apr 2022 10:40:16 +0000
Message-ID: <169802.c1112052274@nixpkgs.nixlore.dev>
In-Reply-To: <169802@nixpkgs.nixlore.dev>
References: <169802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169802#issuecomment-1112052274
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur modules bookmarks and smack are already included in the main package:
```
l ./result/lib/prosody/modules | egrep 'mod_bookmarks|smacks'
dr-xr-xr-x  2 root root 4.0K Jan  1  1970 mod_bookmarks
-r--r--r--  1 root root  17K Jan  1  1970 mod_bookmarks.lua
dr-xr-xr-x  2 root root 4.0K Jan  1  1970 mod_smacks
-r--r--r--  1 root root  29K Jan  1  1970 mod_smacks.lua
```

```diff
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 194c89879f9..0d00e48f48a 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -28,10 +28,8 @@ stdenv.mkDerivation rec {
   # prosody module to comply with XEP-0423 and provide a working
   # default setup.
   nixosModuleDeps = [
-    "bookmarks"
     "cloud_notify"
     "vcard_muc"
-    "smacks"
     "http_upload"
   ];
   src = fetchurl {

```
