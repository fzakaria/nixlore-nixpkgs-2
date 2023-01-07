From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-bug: tweaks; git-bug-migration: init at 0.3.4
Date: Sat, 07 Jan 2023 01:49:03 +0000
Message-ID: <202095.rc1063935052@nixpkgs.nixlore.dev>
In-Reply-To: <202095.rc1063502972@nixpkgs.nixlore.dev>
References: <202095@nixpkgs.nixlore.dev> <202095.rc1063502972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202095#discussion_r1063935052
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-bug/default.nix b/pkgs/applications/version-management/git-bug/default.nix
> @@ -1,9 +1,9 @@
> [...]
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
>  
>  buildGoModule rec {
>    pname = "git-bug";
> -  version = "0.8.0"; # the `rev` below pins the version of the source to get
> -  rev = "v0.8.0";
> +  version = "0.8.0"; # explicit commit hash is passed in ldflags, needed for version info
> +  rev = "a3fa445a9c76631c4cd16f93e1c1c68a954adef7";

There is a `git-bug version --commit` command which normally outputs the whole hash, but I guess that's a small breakage if someone is relying on that to be a hash and not any ref.
