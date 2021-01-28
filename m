From: "anandsuresh" <anandsuresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] [20.09] Backport changes to terraform and terraform-providers
Date: Thu, 28 Jan 2021 13:02:02 +0000
Message-ID: <110964.rc566076077@nixpkgs.nixlore.dev>
In-Reply-To: <110964.rc565854533@nixpkgs.nixlore.dev>
References: <110964@nixpkgs.nixlore.dev> <110964.rc565854533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110964#discussion_r566076077
X-GitHub-Login: anandsuresh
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

I messed up the cherry-pick trying to avoid picking changes from a6ce00c50c36624fec06b2b756a766d4d0f4a888. Missed the `fetchpatch` addition. Fixed now.
