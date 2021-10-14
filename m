From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Thu, 14 Oct 2021 17:28:27 +0000
Message-ID: <141649.rc729197156@nixpkgs.nixlore.dev>
In-Reply-To: <141649.patch.214f1d2e4a42@nixpkgs.nixlore.dev>
References: <141649@nixpkgs.nixlore.dev> <141649.patch.214f1d2e4a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141649#discussion_r729197156
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,83 @@
> [...]
> +            "autosave": true,
> +            "cpu": true,
> +            "opencl": false,
> +            "cuda": false,
> +            "pools": [
> +              {
> +                "url": "pool.supportxmr.com:443",
> +                "user": "your-wallet",

Do this should generate a warning for the user?

This setting seems to not work out of the box and the miner should announce who will receive the new coins mined, This does not seems like an address and should be specified by the user manually.

Another thing that can be done is to type this part using `mkDerivation` + `types.attrOf types.submodule`  but it's not that future proof.
