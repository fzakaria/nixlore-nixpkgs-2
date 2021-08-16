From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Mon, 16 Aug 2021 13:45:14 +0000
Message-ID: <133763.rc689551050@nixpkgs.nixlore.dev>
In-Reply-To: <133763.rc688571492@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev> <133763.rc688571492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#discussion_r689551050
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -2,17 +2,15 @@
>  
>  buildGoPackage rec {

I meant to say that package was previously done with `buildGoPackage` and for that previous version `buildGoModule` also works.

But for newer version, I was only able make `buildGoPackage` to build correctly (after adding additional dependencies from `/tun/netstack/` subdirectory, that has it's own "go.mod" and failed the build with "imports not found"

And `buildGoModule` for newer version doesn't seem to work, as I tried to integrate it after the initial comment

tldr:
keeping  `buildGoPackage` seems to work
attempting to change to `buildGoModule` leads build problems that I don't understand yet

(and I'll modify title to make it informative)
