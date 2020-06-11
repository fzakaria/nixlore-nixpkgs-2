From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: 0.10.3 -> 0.10.4
Date: Thu, 11 Jun 2020 14:34:36 +0000
Message-ID: <90142.rc438832704@nixpkgs.nixlore.dev>
In-Reply-To: <90142.patch.2c6d008cfa0e@nixpkgs.nixlore.dev>
References: <90142@nixpkgs.nixlore.dev> <90142.patch.2c6d008cfa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90142#discussion_r438832704
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix b/pkgs/os-specific/linux/pam_ssh_agent_auth/default.nix
> @@ -1,31 +1,22 @@
> -{ stdenv, fetchpatch, fetchurl, pam, openssl, perl }:
> +{ stdenv, fetchpatch, fetchgit, pam, openssl, perl }:
>  
>  stdenv.mkDerivation rec {
> -  name = "pam_ssh_agent_auth-0.10.3";
> +  name = "pam_ssh_agent_auth-git-master";

Strings like `git-master` should be avoided since they're not a version (they don't start with a digit). E.g. `nix-env` won't consider this the same package anymore.
