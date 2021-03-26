From: "hennersz" <hennersz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 14:31:53 +0000
Message-ID: <117675.rc602340953@nixpkgs.nixlore.dev>
In-Reply-To: <117675.rc602274916@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.rc602274916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602340953
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, kubernetes, installShellFiles }:

ah all-packages.nix, that's the bit I was missing. 

you are right about the cache but there definitely was a situation where I updated my nix channels, then updated my packages ( via home manager) and I saw all the bits of kubernetes getting recompiled rather than just kubectl. 
So maybe I just happend to update before the new kubernetes version was cached?
Do you think the change is still worthwhile for what might actually be quite  a niche situation?
