From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Fri, 11 Dec 2020 23:55:54 +0000
Message-ID: <106454.rc541430893@nixpkgs.nixlore.dev>
In-Reply-To: <106454.rc541421441@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.rc541421441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r541430893
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/1.0.nix b/pkgs/applications/networking/cluster/nomad/1.0.nix
> @@ -0,0 +1,14 @@
> +{ callPackage, buildGoPackage, fetchpatch }:
> +
> +callPackage ./generic.nix {
> +  inherit buildGoPackage;
> +  version = "1.0.0";
> +  sha256 = "04aa8jjjfykj901rqvfb9l9jimk8k0vciznb3m2jx60b4yd7mjqc";
> +  patches = [
> +    # without this patch the -var-file argument is not passed in to `nomad job run`

Fair enough. I don't feel so strongly about this though I would hate for this to land and people start using it only to discover they can't use `-var-file` because it's missing. OTOH, I am also fine with waiting.
