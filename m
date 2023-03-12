From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Sun, 12 Mar 2023 21:56:32 +0000
Message-ID: <216826.c1465310008@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1465310008
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ps.
with
```
@@ -501,6 +501,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Upstream defaulted to disable manpages since they optimize for the much
     # more frequent development builds
     "-Dman=true"
+    "-Dukify=false"
 
     "-Defi=${lib.boolToString withEfi}"
     "-Dgnu-efi=${lib.boolToString withEfi}"
```
`nix build -f . pkgsCross.aarch64-multiplatform.systemd` does compile
