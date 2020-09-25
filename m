From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.1.1 -> 1.2.0
Date: Fri, 25 Sep 2020 10:04:21 +0000
Message-ID: <98728.rc494885014@nixpkgs.nixlore.dev>
In-Reply-To: <98728.rc494879363@nixpkgs.nixlore.dev>
References: <98728@nixpkgs.nixlore.dev> <98728.rc494879363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98728#discussion_r494885014
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
> @@ -51,8 +49,6 @@ buildGoModule rec {
>        --prefix PATH : ${stdenv.lib.makeBinPath [ fuse-overlayfs ]}
>    '';
>  
> -  passthru.tests.docker-tools = nixosTests.docker-tools;

The test passes with this diff applied?

`skopeo` isn't in PATH either.

```diff
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index b2c132afd74..cf54a0e0bae 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -20,7 +20,6 @@
   runCommand,
   runtimeShell,
   shadow,
-  skopeo,
   stdenv,
   storeDir ? builtins.storeDir,
   substituteAll,
@@ -91,7 +90,6 @@ rec {
       outputHashAlgo = "sha256";
       outputHash = sha256;
 
-      nativeBuildInputs = lib.singleton skopeo;
       SSL_CERT_FILE = "${cacert.out}/etc/ssl/certs/ca-bundle.crt";
 
       sourceURL = "docker://${imageName}@${imageDigest}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0db5bc2a53..b642275e0cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18539,8 +18539,6 @@ in
     rcshutdown = "/etc/rc.d/rc.shutdown";
   };
 
-  skopeo = callPackage ../development/tools/skopeo { };
-
   smem = callPackage ../os-specific/linux/smem { };
 
   smimesign = callPackage ../os-specific/darwin/smimesign { };
```
