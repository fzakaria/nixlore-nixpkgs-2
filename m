From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Tue, 24 Aug 2021 08:55:16 +0000
Message-ID: <133763.rc694655362@nixpkgs.nixlore.dev>
In-Reply-To: <133763.rc688491008@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev> <133763.rc688491008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#discussion_r694655362
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/deps.nix b/pkgs/tools/networking/wireguard-go/deps.nix
> @@ -43,6 +57,1748 @@
>        url = "https://go.googlesource.com/tools";
>        rev = "90fa682c2a6e";
>        sha256 = "03ic2xsy51jw9749wl7gszdbz99iijbd2bckgygl6cm9w5m364ak";
> +      moduleDir = "";
> +    };
> +  }
> +    {
> +    goPackagePath = "bazil.org/fuse";

I had that suspicion, but didn't know enough to confirm that without `tun/netstack` the built program would work 

And both `buildGoPackage` and `buildGoModule` attempted to build that module and failed
`..package` failed if no dependencies were provided
`..module` failed with `main module (golang.zx2c4.com/wireguard) does not contain package golang.zx2c4.com/wireguard/tun/netstack`

For educational purpose could you tell me what did you to figure with sertainty out that `tun/netstack` is not a part of "wireguard-go" binary?

And what would you think about possible solution to both `buildGo` functions attempting to build it:
- add patch that would remove the `/tun/netstack` directory
- use `buldGoModule`
presence of the `/tun/netstack` seemed to be the only problem during the `buildGoModule` buildPhase
