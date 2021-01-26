From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Tue, 26 Jan 2021 08:53:31 +0000
Message-ID: <110832.rc564342222@nixpkgs.nixlore.dev>
In-Reply-To: <110832.rc564316873@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.rc564316873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r564342222
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/4.9.nix b/pkgs/applications/version-management/mercurial/4.9.nix
> @@ -10,7 +10,7 @@
>  }:
>  
>  let
> -  inherit (python2Packages) docutils hg-git dulwich python;
> +  inherit (python2Packages) docutils hg-git-0.8.2 dulwich python;

sorry, not sure I understand I am fairly new to nix packaging. Like so?

```diff
diff --git a/pkgs/applications/version-management/mercurial/4.9.nix b/pkgs/applications/version-management/mercurial/4.9.nix
index 472ea0b7c20..3379f6a4138 100644
--- a/pkgs/applications/version-management/mercurial/4.9.nix
+++ b/pkgs/applications/version-management/mercurial/4.9.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl, python2Packages, makeWrapper, unzip
 , guiSupport ? false, tk ? null
 , ApplicationServices
+, hg-git ? hg-git-0.8
 , mercurialSrc ? fetchurl rec {
     meta.name = "mercurial-${meta.version}";
     meta.version = "4.9.1";
@@ -10,7 +11,7 @@
 }:

 let
-  inherit (python2Packages) docutils hg-git-0.8.2 dulwich python;
+  inherit (python2Packages) docutils hg-git dulwich python;

 in python2Packages.buildPythonApplication {

@@ -24,7 +25,7 @@ in python2Packages.buildPythonApplication {
   buildInputs = [ makeWrapper docutils unzip ]
     ++ lib.optionals stdenv.isDarwin [ ApplicationServices ];

-  propagatedBuildInputs = [ hg-git-0.8.12 dulwich ];
+  propagatedBuildInputs = [ hg-git dulwich ];

   makeFlags = [ "PREFIX=$(out)" ];
   ```
