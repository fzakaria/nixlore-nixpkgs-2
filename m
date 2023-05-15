From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Mon, 15 May 2023 13:12:34 +0000
Message-ID: <231435.r1426506689@nixpkgs.nixlore.dev>
In-Reply-To: <231435@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#pullrequestreview-1426506689
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please also add your nixos VM test to the package's `passthru.tests` like so:

```diff
diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 531e08e7cd0..f5c17fcaff6 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, buildGoModule, makeWrapper
 , cacert, moreutils, jq, git, pkg-config, yarn, python3
 , esbuild, nodejs_16, libsecret, xorg, ripgrep
-, AppKit, Cocoa, Security, cctools }:
+, AppKit, Cocoa, Security, cctools, nixosTests }:
 
 let
   system = stdenv.hostPlatform.system;
@@ -164,6 +164,10 @@ in stdenv.mkDerivation rec {
     ln -s ${nodejs}/bin/node $out
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) openvscode-server;
+  };
+
   meta = with lib; {
     description = "Run VS Code on a remote machine";
     longDescription = ''
```

---

And please consider rephrasing your commits messages to

`nixos/openvscode-server: init` and
`nixosTests.openvscode-server: init` (or `nixos/tests/openvscode-server: init`)

---

And add an entry to https://github.com/NixOS/nixpkgs/blob/5ff59e34f93324297e18009bb27e81e8cd46f0d2/nixos/doc/manual/release-notes/rl-2305.section.md

---

There is also #229030, but I don't think there is an RFC enforcing it yet.
