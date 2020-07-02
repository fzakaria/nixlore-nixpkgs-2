From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runc: 1.0.0-rc90 -> 1.0.0-rc91
Date: Thu, 02 Jul 2020 08:33:27 +0000
Message-ID: <91979.rc448838427@nixpkgs.nixlore.dev>
In-Reply-To: <91979.rc448811176@nixpkgs.nixlore.dev>
References: <91979@nixpkgs.nixlore.dev> <91979.rc448811176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91979#discussion_r448838427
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

So we still have to use `buildGoPackage` because of `docker` which needs the build to be compatible with all of its vendored versions of `runc`.
