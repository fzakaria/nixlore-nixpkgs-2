From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.1 -> 1.5.2, use buildGoModule
Date: Thu, 10 Jun 2021 01:16:45 +0000
Message-ID: <123741.rc648783142@nixpkgs.nixlore.dev>
In-Reply-To: <123741.rc637878321@nixpkgs.nixlore.dev>
References: <123741@nixpkgs.nixlore.dev> <123741.rc637878321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123741#discussion_r648783142
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -32,7 +32,7 @@ rec {
>        patches = [];
>      });
>  
> -    docker-containerd = containerd.overrideAttrs (oldAttrs: {
> +    docker-containerd = (callPackage ./containerd.nix {}).overrideAttrs (oldAttrs: {

If you rebase on master this isn't needed now, we can keep the `pkgs.containerd` override and drop the pinned `buildGoPackage` version.
