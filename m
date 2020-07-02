From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runc: 1.0.0-rc90 -> 1.0.0-rc91
Date: Thu, 02 Jul 2020 08:00:50 +0000
Message-ID: <91979.rc448819586@nixpkgs.nixlore.dev>
In-Reply-To: <91979.rc448811176@nixpkgs.nixlore.dev>
References: <91979@nixpkgs.nixlore.dev> <91979.rc448811176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91979#discussion_r448819586
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/runc/default.nix b/pkgs/applications/virtualization/runc/default.nix
> @@ -12,33 +12,29 @@
>  , nixosTests
>  }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {

We're still using the upstream vendor so there isn't a practical difference except that we don't need to deal with GOPATH. This is the only podman related package than hasn't already been changed to `buildGoModule`.

> There is some push in nixpkgs to get rid of or reduce the usage of the latter.

AFAIK `buildGoModule` itself isn't a problem, only when it uses fixed outputs.
