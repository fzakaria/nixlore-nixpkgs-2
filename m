From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp: drop
Date: Sat, 04 Jun 2022 11:13:33 +0000
Message-ID: <176224.c1146590153@nixpkgs.nixlore.dev>
In-Reply-To: <176224@nixpkgs.nixlore.dev>
References: <176224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176224#issuecomment-1146590153
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to do something like the following first (or at least do that on release branch):

```patch
--- a/pkgs/applications/office/marp/default.nix
+++ b/pkgs/applications/office/marp/default.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Markdown presentation writer, powered by Electron";
     homepage = "https://yhatt.github.io/marp/";
+    knownVulnerabilities = [
+      "Remote code execution: https://github.com/yhatt/marp/issues/276"
+    ];
     license = licenses.mit;
     maintainers = [ maintainers.puffnfresh ];
     platforms = [ "x86_64-linux" ];
```
