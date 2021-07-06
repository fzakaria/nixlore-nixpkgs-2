From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kvmfr: init at $looking-glass-client.version
Date: Tue, 06 Jul 2021 16:41:25 +0000
Message-ID: <129460.rc664717274@nixpkgs.nixlore.dev>
In-Reply-To: <129460.patch.77488646553e@nixpkgs.nixlore.dev>
References: <129460@nixpkgs.nixlore.dev> <129460.patch.77488646553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129460#discussion_r664717274
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = ''
> +      This kernel module implements a basic interface to the IVSHMEM device for LookingGlass when using LookingGlass in VM->VM mode
> +      Additionally, in VM->host mode, it can be used to generate a shared memory device on the host machine that supports dmabuf
> +    '';
> +    homepage = "https://github.com/gnif/LookingGlass";
> +    license = licenses.gpl2Only;

The `lookingglass` derivation uses `licenses.gpl2Plus` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/looking-glass-client/default.nix#L48). Either that one or this here is wrong then, as they're using the same source.
