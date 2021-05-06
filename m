From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Thu, 06 May 2021 03:36:31 +0000
Message-ID: <121870.rc627054995@nixpkgs.nixlore.dev>
In-Reply-To: <121870.rc627035028@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev> <121870.rc627035028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#discussion_r627054995
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -66,7 +66,7 @@ in rec {
>    # These are the extra arguments passed to every module.  In
>    # particular, Nixpkgs is passed through the "pkgs" argument.
>    extraArgs = extraArgs_ // {
> -    inherit baseModules extraModules modules;
> +    inherit specialArgs baseModules extraModules modules;

Could we do something like this instead?
```
diff --git a/lib/modules.nix b/lib/modules.nix
index cc38e4cba87..97e3081c4b3 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -119,7 +119,7 @@ rec {
         };
 
         config = {
-          _module.args = args;
+          _module.args = args // { inherit specialArgs; };
         };
       };
```
~~I have no idea if that could break something.~~ just tested this seems to work ok too
