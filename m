From: "hennersz" <hennersz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 14:12:53 +0000
Message-ID: <117675.rc602326498@nixpkgs.nixlore.dev>
In-Reply-To: <117675.rc602271682@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.rc602271682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602326498
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, kubernetes, installShellFiles }:
> -
> +let
> +  kubernetesKubectlOnly = kubernetes.override { components = []; };
> +in
>  stdenv.mkDerivation {
> -  name = "kubectl-${kubernetes.version}";
> +  name = "kubectl-${kubernetesKubectlOnly.version}";

do you mean change this to `name = "kubectl-${kubernetesKubectlOnly.pname}/${kubernetesKubectlOnly.version}";`?
