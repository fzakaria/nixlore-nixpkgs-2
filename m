From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] [20.09] Backport changes to terraform and terraform-providers
Date: Thu, 28 Jan 2021 06:46:28 +0000
Message-ID: <110964.rc565854533@nixpkgs.nixlore.dev>
In-Reply-To: <110964.patch.e3ca83dcebd4@nixpkgs.nixlore.dev>
References: <110964@nixpkgs.nixlore.dev> <110964.patch.e3ca83dcebd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110964#discussion_r565854533
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
> @@ -19,15 +19,23 @@
> [...]
>    pname = "terraform-provider-libvirt";
> -  version = "0.6.2";
> +  version = "0.6.3";
>  
>    goPackagePath = "github.com/dmacvicar/terraform-provider-libvirt";
>  
> +  patches = [
> +    (fetchpatch {

To fix the eval error `fetchpatch` has to be brought into scope.
