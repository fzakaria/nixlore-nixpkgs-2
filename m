From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Mon, 16 Aug 2021 13:23:04 +0000
Message-ID: <133763.rc689533439@nixpkgs.nixlore.dev>
In-Reply-To: <133763.rc688571492@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev> <133763.rc688571492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#discussion_r689533439
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -2,17 +2,15 @@
>  
>  buildGoPackage rec {

Hello! 

I've read several discussions about buildGoModule vs buildGoPackage
it seems that `buildGoModule` is using newer "go" packaging system, whicle `buildGoPackage` relies on "go-path"

And in the discussions there are several negative comments on `buildGoModule` because it uses fixed output derivation
Yet it seem now it's possible to have `buildGoModule` with "deps.nix" from `vgo2nix` which would solve the problem

So I tried to setup `buildGoModule`, encountered problem
```
> Building subPackage ./tun/netstack
> main module (golang.zx2c4.com/wireguard) does not contain package golang.zx2c4.com/wireguard/tun/netstack
```

Previous version of `wireguard-go` builds just fine, but current version has issues
Yet seems to build fine with `buildGoPackage`

I am not specialist in go, maybe the code setup is in some way incompatible with generic modules build
The "tun/netstack" is in repo subdirectory with its own `go.mod` file and that seems dissimilar to other dependencies of the package

Would you say the importance of using `buildGoModule` here warrants investigation into build problems
Or maybe it's ok to leave it as `buildGoPackage` for now and try again during next update?

Maybe until then new packaging approach would be finalized & approved by community:
https://www.tweag.io/blog/2021-03-04-gomod2nix/
