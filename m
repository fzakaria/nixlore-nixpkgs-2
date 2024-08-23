From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: allow man-cache to be fetched from cache
Date: Fri, 23 Aug 2024 02:26:06 +0000
Message-ID: <200919.c2306067250@nixpkgs.nixlore.dev>
In-Reply-To: <200919@nixpkgs.nixlore.dev>
References: <200919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200919#issuecomment-2306067250
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have the opposite problem: I'm rebuilding `man-db` frequently since I have various package overrides and this change causes Nix to copy over a bunch of stuff to my 3 remote builders when it could just run the command locally - where the packages already are.

@lovesegfault Since you originally saw long rebuilds, could you test with this patch to prefer local builds without excluding substitutions? I'm using it right now and it seems to work, so if it works for you I can make an official PR.

```patch
diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index d557b5e20b0f..9d5882039992 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -64,6 +64,7 @@ in
       let
         manualCache = pkgs.runCommand "man-cache" {
           nativeBuildInputs = [ cfg.package ];
+          preferLocalBuild = true;
         } ''
           echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
           mandb -C man.conf -psc >/dev/null 2>&1
```
