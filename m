From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Fri, 27 May 2022 16:40:52 +0000
Message-ID: <174691.rc883776537@nixpkgs.nixlore.dev>
In-Reply-To: <174691.patch.8485bfc9bf50@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev> <174691.patch.8485bfc9bf50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#discussion_r883776537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -1,7 +1,13 @@
> [...]
> -# Warning: this blob runs on the main CPU (not the GPU) at privilege
> -# level EL3, which is above both the kernel and the hypervisor.
> +# Warning: this blob (hdcp.bin) runs on the main CPU (not the GPU) at
> +# privilege level EL3, which is above both the kernel and the
> +# hypervisor.
> +#
> +# This parameter applies only to platforms which are believed to use
> +# hdcp.bin.  On all other platforms, or if this

```suggestion
# hdcp.bin. On all other platforms, or if this
```
