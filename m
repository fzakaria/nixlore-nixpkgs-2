From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trinitycore_{335,434,rolling}: init
Date: Mon, 07 Aug 2023 23:52:33 +0000
Message-ID: <247779.rc1286472977@nixpkgs.nixlore.dev>
In-Reply-To: <247779.patch.5d0014729a4b@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev> <247779.patch.5d0014729a4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779#discussion_r1286472977
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trinitycore/434.nix b/pkgs/servers/trinitycore/434.nix
> @@ -0,0 +1,9 @@
> [...]
> +
> +callPackage ./generic.nix (args // {
> +  owner = "The-Cataclysm-Preservation-Project";
> +  version = "TDB434.22011";
> +  commit = "1a1f0b767dcbb75a526b8f8213e7360f14fa2b7d";
> +  sha256 = "0286xcfbvs0bknpwkx7wn9i93r96afgv137rwww6cvhnx8lapya0";
> +  broken = true; # requires openssl<3
> +})

```patch
diff --git a/pkgs/servers/trinitycore/434.nix b/pkgs/servers/trinitycore/434.nix
index cbefe12680ff..38894b1922fa 100644
--- a/pkgs/servers/trinitycore/434.nix
+++ b/pkgs/servers/trinitycore/434.nix
@@ -1,9 +1,8 @@
 { callPackage, ... } @ args:
 
-callPackage ./generic.nix (args // {
+callPackage ./generic.nix (args {
   owner = "The-Cataclysm-Preservation-Project";
-  version = "TDB434.22011";
-  commit = "1a1f0b767dcbb75a526b8f8213e7360f14fa2b7d";
-  sha256 = "0286xcfbvs0bknpwkx7wn9i93r96afgv137rwww6cvhnx8lapya0";
-  broken = true; # requires openssl<3
+  version = "TDB434.22011-815"; # git describe --tags
+  commit = "bfd31d59c20f6130f1914ceb8b9b1f2d1e797bcd";
+  hash = "sha256-HgpsR7qtSvWoFDCJHDMKWK8k9L5dEFkcQ7K4OC5cu/g=";
 })
