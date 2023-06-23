From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lapce: Disable internal updater
Date: Fri, 23 Jun 2023 03:06:10 +0000
Message-ID: <239274.rc1239273581@nixpkgs.nixlore.dev>
In-Reply-To: <239274.rc1239269744@nixpkgs.nixlore.dev>
References: <239274@nixpkgs.nixlore.dev> <239274.rc1239269744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239274#discussion_r1239273581
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -84,6 +84,10 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> +  patches = [
> +    ./disable-updater.patch

I've tried that as @wiryfuture  have noted, that didn't work

i think its because lapce is split into multiple crates and that feature is in lapce-ui crate
