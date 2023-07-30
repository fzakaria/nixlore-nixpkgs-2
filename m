From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.1.1 -> 1.2.0
Date: Sun, 30 Jul 2023 12:29:54 +0000
Message-ID: <243966.c1657127646@nixpkgs.nixlore.dev>
In-Reply-To: <243966@nixpkgs.nixlore.dev>
References: <243966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243966#issuecomment-1657127646
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says [ce52bf9](https://github.com/NixOS/nixpkgs/commit/ce52bf9cc39c66850a399cb573b50bce809658c5) `meson: 1.1.1 -> 1.2.0` broke `gupnp` in `staging` as:

quick fix:
```diff
--- a/pkgs/development/libraries/gupnp/default.nix
+++ b/pkgs/development/libraries/gupnp/default.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
     })
   ];

+  postPatch = ''
+    rm subprojects/gssdp-1.2.wrap
+  '';
+
   depsBuildBuild = [
     pkg-config
   ];
```
