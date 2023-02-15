From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvAdapters: add useMoldLinker
Date: Wed, 15 Feb 2023 21:22:40 +0000
Message-ID: <216383.c1432051438@nixpkgs.nixlore.dev>
In-Reply-To: <216383@nixpkgs.nixlore.dev>
References: <216383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216383#issuecomment-1432051438
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mold doesn't install an ld

I guess we can just apply this [patch](https://gist.github.com/azahi/184baff55b7dbf9d230000e3ba74f699) in the scope of this PR to avoid opening more PRs.
```diff
diff --git i/pkgs/development/tools/mold/default.nix w/pkgs/development/tools/mold/default.nix
index bb55ba80796..4b2b35fb26f 100644
--- i/pkgs/development/tools/mold/default.nix
+++ w/pkgs/development/tools/mold/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, makeWrapper
 , cmake
 , mimalloc
 , ninja
@@ -45,6 +46,10 @@ stdenv.mkDerivation rec {
     "-faligned-allocation"
   ];
 
+  postInstall = ''
+    makeWrapper "$out/bin/mold" "$out/bin/ld"
+  '';
+
   passthru.tests.version = testers.testVersion { package = mold; };
 
   meta = with lib; {
```

> Mold doesn't support all the flags our wrapper uses yet

I'm not sure about a 100% flag parity to GNU `ld`, but I've used `mold` as a drop-in replacement for it in a few relatively big projects for a while now (not on NixOS) and had alsmost no issues.
