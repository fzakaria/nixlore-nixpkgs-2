From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rclone: build with 'cmount' support
Date: Mon, 05 Apr 2021 03:08:24 +0000
Message-ID: <117119.rc606897924@nixpkgs.nixlore.dev>
In-Reply-To: <117119.patch.c19e34df2182@nixpkgs.nixlore.dev>
References: <117119@nixpkgs.nixlore.dev> <117119.patch.c19e34df2182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117119#discussion_r606897924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -17,9 +20,13 @@ buildGoModule rec {
> [...]
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = lib.optional enableCmount (if stdenv.isDarwin then macfuse-stubs else fuse);
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];
>  
> -  buildFlagsArray = [ "-ldflags=-s -w -X github.com/rclone/rclone/fs.Version=${version}" ];
> +  buildFlagsArray = [
> +    "-tags=cmount"

This will not be disabled if I set enableCmount to false.
