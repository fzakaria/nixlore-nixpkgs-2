From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: take extraPlugins packageset from package option
Date: Fri, 08 Dec 2023 13:58:59 +0000
Message-ID: <257503.rc1420479606@nixpkgs.nixlore.dev>
In-Reply-To: <257503.rc1416256713@nixpkgs.nixlore.dev>
References: <257503@nixpkgs.nixlore.dev> <257503.rc1416256713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257503#discussion_r1420479606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -391,12 +391,11 @@ in
>        };
>  
>        extraPlugins = mkOption {
> -        type = types.listOf types.path;
> -        default = [];
> -        example = literalExpression "with pkgs.postgresql_15.pkgs; [ postgis pg_repack ]";
> +        type = with types; functionTo (listOf path);

I tested this with the following diff and ran `nix-build -A nixosTests.postgis` which worked. Thanks!

```diff
diff --git a/nixos/tests/postgis.nix b/nixos/tests/postgis.nix
index 09c738b938ba..4a621061e72a 100644
--- a/nixos/tests/postgis.nix
+++ b/nixos/tests/postgis.nix
@@ -12,7 +12,7 @@
         services.postgresql = {
             enable = true;
             package = pkgs.postgresql;
-            extraPlugins = ps: with ps; [
+            extraPlugins = with pkgs.postgresql.pkgs; [
               postgis
             ];
         };
```
