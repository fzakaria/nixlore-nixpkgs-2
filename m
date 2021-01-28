From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] [20.09] Backport changes to terraform and terraform-providers
Date: Thu, 28 Jan 2021 06:54:47 +0000
Message-ID: <110964.rc565857627@nixpkgs.nixlore.dev>
In-Reply-To: <110964.rc565854533@nixpkgs.nixlore.dev>
References: <110964@nixpkgs.nixlore.dev> <110964.rc565854533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110964#discussion_r565857627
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

It strange why your [cherry-pick](https://github.com/NixOS/nixpkgs/pull/110964/commits/397228ca42dddd7b4a40a2176acf76e5baeb673a) of https://github.com/NixOS/nixpkgs/commit/bbdad5fa19532d596a55feaf28021f55e856c89c did not bring `fetchpatch` into scope because the latter does include it. Anyway, I would just add a new commit that fixes it.
