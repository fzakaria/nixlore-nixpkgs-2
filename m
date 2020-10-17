From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vanity-hash: init at 2020-02-26
Date: Sat, 17 Oct 2020 14:25:13 +0000
Message-ID: <95717.rc506948423@nixpkgs.nixlore.dev>
In-Reply-To: <95717.patch.c004bcab9ca4@nixpkgs.nixlore.dev>
References: <95717@nixpkgs.nixlore.dev> <95717.patch.c004bcab9ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95717#discussion_r506948423
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-vanity-hash/default.nix b/pkgs/applications/version-management/git-and-tools/git-vanity-hash/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-vanity-hash-unstable";
> +  version = "2020-02-26";

I'm not sure where to put the unstable. If it goes in the pname, then the pname doesn't match the attrpath which seems unfortunate. If you put it in the version, then the pname won't match the name returned by `builtins.parseDrvName`.

I think it is probably better to include "unstable" in the version, but I'm open to other suggestions. I'm sad I'm not aware of official consensus on this issue.
