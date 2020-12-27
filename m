From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Sun, 27 Dec 2020 09:21:05 +0000
Message-ID: <104848.rc549087974@nixpkgs.nixlore.dev>
In-Reply-To: <104848.patch.7d42517d83b4@nixpkgs.nixlore.dev>
References: <104848@nixpkgs.nixlore.dev> <104848.patch.7d42517d83b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848#discussion_r549087974
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -9,20 +9,20 @@
> [...]
> -    sha256 = "0j5yxg6ay6sic194skz6vjzg6yvrpb3gvypvs0frjrcjbsl1j4f8";
> +    url = "mirror://kde/stable/kstars/kstars-${version}.tar.xz";
> +    sha256 = "0fpkm75abn0hhdhfyvpfl6n0fr7gvw63xhb4hvwdrglhkf2nxam1";
>    };
>  
>    patches = [
> -    ./indi-fix.patch
> +    ./fs-fixes.patch

This patch should be explained:

- Who wrote the patch?
- Should we expect the next release to not need the patch?
- Is upstream aware of the changes required here for NixOS?

If upstream was submitted the patch, you should use `fetchpatch`.
