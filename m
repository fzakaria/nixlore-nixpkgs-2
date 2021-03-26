From: "hennersz" <hennersz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 14:16:13 +0000
Message-ID: <117675.rc602329006@nixpkgs.nixlore.dev>
In-Reply-To: <117675.rc602274916@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.rc602274916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602329006
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, kubernetes, installShellFiles }:

Hi, I'm  still quite new to nix so I'm not quite sure how to do this. I think I understand the problem in that no matter if a user overrides kubernetes themselves, this code will always override it again. 

My instinct is to change it to `{ stdenv, pkgs, kubernetes ? pkgs.kubernetes.override { components = []; }, installShellFiles }:` but this doesn't do what I want where all the binaries get built rather than just kubectl and kubeadm
