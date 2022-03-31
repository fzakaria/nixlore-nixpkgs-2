From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add patch to fix MTP devices
Date: Thu, 31 Mar 2022 20:17:16 +0000
Message-ID: <166711.rc839983881@nixpkgs.nixlore.dev>
In-Reply-To: <166711.patch.5e0e09dad3d3@nixpkgs.nixlore.dev>
References: <166711@nixpkgs.nixlore.dev> <166711.patch.5e0e09dad3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166711#discussion_r839983881
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -88,6 +88,11 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./fix-qemu-ga.patch
> +    # MTP Devices were broken in QEMU 6.1.0, this patch fixes that.
> +     (pkgs.fetchpatch {

```suggestion
     (fetchpatch {
```
