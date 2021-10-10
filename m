From: =?utf-8?q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: Add needed python modules puremagic and guessit
Date: Sun, 10 Oct 2021 19:07:08 +0000
Message-ID: <141205.patch.8df67d178d5b@nixpkgs.nixlore.dev>
In-Reply-To: <141205@nixpkgs.nixlore.dev>
References: <141205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141205/commits/8df67d178d5bd3e63c4075e404ef166f3c3c935d
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without these, setting `services.sabnzbd.enable = true` fails to start the
sabnzbd service with:
```
okt 10 18:57:09 airtop sabnzbd[1625042]: Traceback (most recent call last):
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/SABnzbd.py", line 56, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     import sabnzbd
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/__init__.py", line 91, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     import sabnzbd.rss as rss
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/rss.py", line 35, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     import sabnzbd.emailer as emailer
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/emailer.py", line 36, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     from sabnzbd.notifier import check_cat
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/notifier.py", line 36, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     from sabnzbd.newsunpack import create_env
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/newsunpack.py", line 60, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     from sabnzbd.nzbstuff import NzbObject, NzbFile
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/nzbstuff.py", line 89, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     from sabnzbd.deobfuscate_filenames import is_probably_obfuscated
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/deobfuscate_filenames.py", line 38, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     import sabnzbd.utils.file_extension as file_extension
okt 10 18:57:09 airtop sabnzbd[1625042]:   File "/nix/store/0z8z40h0197r6g91q3sal97zswbvfg5k-sabnzbd-3.4.0/sabnzbd/utils/file_extension.py", line 8, in <module>
okt 10 18:57:09 airtop sabnzbd[1625042]:     import puremagic
okt 10 18:57:09 airtop sabnzbd[1625042]: ModuleNotFoundError: No module named 'puremagic'
```
---
 pkgs/servers/sabnzbd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index 0669d1004be0..fc5061d75d56 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -17,6 +17,8 @@ let
     configobj
     feedparser
     sabyenc3
+    puremagic
+    guessit
   ]);
   path = lib.makeBinPath [ par2cmdline unrar unzip p7zip ];
 in stdenv.mkDerivation rec {
