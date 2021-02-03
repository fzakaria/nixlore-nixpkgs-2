From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libvirt: add patch for CVE-2020-25637
Date: Wed, 03 Feb 2021 09:02:05 +0000
Message-ID: <111708.rc569239345@nixpkgs.nixlore.dev>
In-Reply-To: <111708.patch.dea45a4de2d7@nixpkgs.nixlore.dev>
References: <111708@nixpkgs.nixlore.dev> <111708.patch.dea45a4de2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111708#discussion_r569239345
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -33,6 +33,14 @@ in stdenv.mkDerivation rec {
> [...]
>        };
>  
> +  patches = [
> +    # Patches for CVE-2020-25637
> +    ./patches/0001-rpc-gendispatch-handle-empty-flags.patch
> +    ./patches/0002-rpc-add-support-for-filtering-acls-by-uint-params.patch
> +    ./patches/0003-rpc-require-write-acl-for-guest-agent-in-virDomainIn.patch
> +    ./patches/0004-qemu-agent-set-ifname-to-NULL-after-freeing.patch

Since these patches are in the upstream git repo and have stable URLs, I think it is preferable to use `fetchpatch`. Otherwise, auditing the derivation requires explicitly downloading and comparing the patch files against the upstream diffs.
