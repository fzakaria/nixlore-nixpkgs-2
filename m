From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy: allow overriding in mopidyPackages scope
Date: Sun, 11 Apr 2021 21:15:46 +0000
Message-ID: <118478.rc611247047@nixpkgs.nixlore.dev>
In-Reply-To: <118478.patch.56a9a8c659db@nixpkgs.nixlore.dev>
References: <118478@nixpkgs.nixlore.dev> <118478.patch.56a9a8c659db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118478#discussion_r611247047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
> @@ -1,46 +1,39 @@
> -{ newScope, python }:
> +{ lib, pkgs, python }:
>  
>  # Create a custom scope so we are consistent in which python version is used
> +lib.makeScope pkgs.newScope (self: with self; {

```suggestion
lib.makeScope newScope (self: with self; {
```
