From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 14:19:47 +0000
Message-ID: <117675.rc602331777@nixpkgs.nixlore.dev>
In-Reply-To: <117675.rc602274916@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.rc602274916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602331777
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, kubernetes, installShellFiles }:

Look at all-packages.nix: `kubectl = callPackage ../applications/networking/cluster/kubectl { };`
callPackage is a magical function that imports the attributes automatically but you can change the default to be:
`kubectl = callPackage ../applications/networking/cluster/kubectl { kubernetes = kubernetes.override { components = []; }; };`
