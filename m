From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add musl patches
Date: Tue, 26 Oct 2021 17:11:11 +0000
Message-ID: <141973.c952142105@nixpkgs.nixlore.dev>
In-Reply-To: <141973@nixpkgs.nixlore.dev>
References: <141973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141973#issuecomment-952142105
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus I rebased, now systemd will build. You also need to disable tests of libical:

```
diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
index 909ee73e69a..4eb8670664b 100644
--- a/pkgs/development/libraries/libical/default.nix
+++ b/pkgs/development/libraries/libical/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
 
   # Using install check so we do not have to manually set
   # LD_LIBRARY_PATH and GI_TYPELIB_PATH variables
-  doInstallCheck = true;
+  doInstallCheck = false;
   enableParallelChecking = false;
   preInstallCheck = if stdenv.isDarwin then ''
     for testexe in $(find ./src/test -maxdepth 1 -type f -executable); do

```

Then you should be able to build `pkgsMusl.bluez`.

@SuperSandro2000 if you look closely, the portion you commented on is not edited by this PR.
