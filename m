From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listFilesRecursive: use local function for recursion
Date: Sun, 16 Oct 2022 16:57:45 +0000
Message-ID: <195837.rc996466662@nixpkgs.nixlore.dev>
In-Reply-To: <195837.patch.3ae8328ac4e5@nixpkgs.nixlore.dev>
References: <195837@nixpkgs.nixlore.dev> <195837.patch.3ae8328ac4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195837#discussion_r996466662
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -47,11 +47,13 @@
> [...]
> -  listFilesRecursive = dir: lib.flatten (lib.mapAttrsToList (name: type:
> -    if type == "directory" then
> -      lib.filesystem.listFilesRecursive (dir + "/${name}")
> -    else
> -      dir + "/${name}"
> -  ) (builtins.readDir dir));
> +  listFilesRecursive = dir: let
> +    recurse = dir: lib.flatten (lib.mapAttrsToList (name: type:

This `dir` shadows the outer `dir`, which isn't great.
The outer `dir` isn't even needed though, at which point you might as well remove the let binding, and we're back to square one.
To me, this implementation is more complicated and the steps required to reach this form are simple refactoring techniques. I don't think it's the purpose of this function's implementation to be something other than the simplest definition it can reasonably be.
