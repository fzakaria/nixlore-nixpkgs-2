From: "SamirHafez" <SamirHafez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rescuetime: add multiPlatform updateScript
Date: Thu, 26 Nov 2020 07:48:17 +0000
Message-ID: <104993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104993
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Include different platforms in the updateScript

###### Things done
Run a loop for each platform to `update-source-version`

```
Going to be running update for following packages:
 - rescuetime-2.16.4.2

Press Enter key to continue...

Running update for:
 - rescuetime-2.16.4.2: UPDATING ...
 - rescuetime-2.16.4.2: DONE.

Packages updated!
```
results in
```diff
 let
-  version = "2.16.4.2";
+  version = "2.16.5.1";
   src =
     if stdenv.hostPlatform.system == "i686-linux" then fetchurl {
       name = "rescuetime-installer.deb";
       url = "https://www.rescuetime.com/installers/rescuetime_${version}_i386.deb";
-      sha256 = "0zyal9n3rfj8i13v1q25inq6qyil7897483cdhqvwpb8wskrij4c";
+      sha256 = "1xrvyy0higc1fbc8ascpaszvg2bl6x0a35bzmdq6dkay48hnrd8b";
     } else fetchurl {
       name = "rescuetime-installer.deb";
       url = "https://www.rescuetime.com/installers/rescuetime_${version}_amd64.deb";
-      sha256 = "03bmnkxhip1wilnfqs8akmy1hppahxrmnm8gasnmw5s922vn06cv";
+      sha256 = "09ng0yal66d533vzfv27k9l2va03rqbqmsni43qi3hgx7w9wx5ii";
     };
 in mkDerivation rec {
   # https://www.rescuetime.com/updates/linux_release_notes.html
```

/cc @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104993
base-commit: a50602546e0f72e49d05bc53b866e22273950b3b
