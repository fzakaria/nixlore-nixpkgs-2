From: "Simarra" <loic.martel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] pkg(cozy-drive): Add Cozy Drive package.
Date: Sat, 05 Mar 2022 10:19:21 +0000
Message-ID: <162870.patch.619c4ddff682@nixpkgs.nixlore.dev>
In-Reply-To: <162870@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870/commits/619c4ddff682c1e2b805ae894a8464841751af33
X-GitHub-Login: Simarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Simarra                                       | 34 ++++++++++++++++++
 maintainers/maintainer-list.nix               |  6 ++++
 .../manual/release-notes/rl-2111.section.md   |  3 +-
 .../networking/cozy-drive/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 5 files changed, 80 insertions(+), 1 deletion(-)
 create mode 100644 Simarra
 create mode 100644 pkgs/applications/networking/cozy-drive/default.nix

diff --git a/Simarra b/Simarra
new file mode 100644
index 000000000000..b9c3d843d3fa
--- /dev/null
+++ b/Simarra
@@ -0,0 +1,34 @@
+{
+  "login": "Simarra",
+  "id": 14372987,
+  "node_id": "MDQ6VXNlcjE0MzcyOTg3",
+  "avatar_url": "https://avatars.githubusercontent.com/u/14372987?v=4",
+  "gravatar_id": "",
+  "url": "https://api.github.com/users/Simarra",
+  "html_url": "https://github.com/Simarra",
+  "followers_url": "https://api.github.com/users/Simarra/followers",
+  "following_url": "https://api.github.com/users/Simarra/following{/other_user}",
+  "gists_url": "https://api.github.com/users/Simarra/gists{/gist_id}",
+  "starred_url": "https://api.github.com/users/Simarra/starred{/owner}{/repo}",
+  "subscriptions_url": "https://api.github.com/users/Simarra/subscriptions",
+  "organizations_url": "https://api.github.com/users/Simarra/orgs",
+  "repos_url": "https://api.github.com/users/Simarra/repos",
+  "events_url": "https://api.github.com/users/Simarra/events{/privacy}",
+  "received_events_url": "https://api.github.com/users/Simarra/received_events",
+  "type": "User",
+  "site_admin": false,
+  "name": null,
+  "company": null,
+  "blog": "",
+  "location": null,
+  "email": null,
+  "hireable": null,
+  "bio": null,
+  "twitter_username": null,
+  "public_repos": 16,
+  "public_gists": 0,
+  "followers": 2,
+  "following": 3,
+  "created_at": "2015-09-20T17:15:53Z",
+  "updated_at": "2021-09-19T13:08:33Z"
+}
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bdce9f9c93ed..b16a9fd7486a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12572,5 +12572,11 @@
     github = "mbprtpmnr";
     githubId = 88109321;
   };
+  simarra = {
+    name = "simarra";
+    email = "loic.martel@protonmail.com";
+    github = "simarra";
+    githubId = 14372987;
+  };
 
 }
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 0b0ffc4b03b6..19e27ddb9ea7 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -27,7 +27,6 @@ In addition to numerous new and upgraded packages, this release has the followin
 - [btrbk](https://digint.ch/btrbk/index.html), a backup tool for btrfs subvolumes, taking advantage of btrfs specific capabilities to create atomic snapshots and transfer them incrementally to your backup locations. Available as [services.btrbk](options.html#opt-services.brtbk.instances).
 
 - [clipcat](https://github.com/xrelkd/clipcat/), an X11 clipboard manager written in Rust. Available at [services.clipcat](options.html#o
-pt-services.clipcat.enable).
 
 - [geoipupdate](https://github.com/maxmind/geoipupdate), a GeoIP database updater from MaxMind. Available as [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
 
@@ -264,6 +263,8 @@ subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable
 
 - The `isabelle` package has been upgraded from 2020 to 2021
 
+- The `cozy-drive` package has been added. v3.29.0.
+
 - the `mingw-64` package has been upgraded from 6.0.0 to 9.0.0
 
 - `tt-rss` was upgraded to the commit on 2021-06-21, which has breaking changes. If you use `services.tt-rss.extraConfig` you should migrate to the `putenv`-style configuration. See [this Discourse post](https://community.tt-rss.org/t/rip-config-php-hello-classes-config-php/4337) in the tt-rss forums for more details.
diff --git a/pkgs/applications/networking/cozy-drive/default.nix b/pkgs/applications/networking/cozy-drive/default.nix
new file mode 100644
index 000000000000..d70627ba2dd6
--- /dev/null
+++ b/pkgs/applications/networking/cozy-drive/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchurl
+, appimageTools
+}:
+
+let
+  pname = "cozydrive";
+  version = "3.29.0";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/cozy-labs/cozy-desktop/releases/download/v${version}/Cozy-Drive-${version}-x86_64.AppImage";
+    sha256 = "12vjk1rxljjg14hm66iyqda3a5rgs5s7vsss0s6kf8v0yr7czc84";
+  };
+  appimageContents = appimageTools.extract { inherit name src; };
+
+in
+appimageTools.wrapType2 {
+  inherit name src;
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+
+  meta = with lib; {
+    description = "Cozy Drive is a synchronization tool for your files and folders with Cozy Cloud.";
+    homepage = "https://cozy.io";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ Simarra ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb1330550ecd..1a3f0360d862 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23644,6 +23644,8 @@ with pkgs;
     buildGoPackage = buildGo115Package;
   };
 
+  cozy-drive = callPackage ../applications/networking/cozy-drive {};
+
   cq-editor = libsForQt5.callPackage ../applications/graphics/cq-editor {
     python3Packages = python37Packages;
   };
