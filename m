From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: init at 0.2.2
Date: Sun, 12 Dec 2021 08:34:01 +0000
Message-ID: <150282.rc767241337@nixpkgs.nixlore.dev>
In-Reply-To: <150282.rc767214999@nixpkgs.nixlore.dev>
References: <150282@nixpkgs.nixlore.dev> <150282.rc767214999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150282#discussion_r767241337
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, go

Maybe not a use case but I was curious if `go` version of `colima` could be overridden (for the future e.g. if they are behind the nix `go` default version).

I tried `nix-shell -I nixpkgs=$(pwd) -E "{ pkgs ? import <nixpkgs> {} }: let colima = pkgs.colima.override { go = pkgs.go_1_15; }; in pkgs.mkShell { buildInputs = [ colima ]; }"`
