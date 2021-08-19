From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 19 Aug 2021 21:29:51 +0000
Message-ID: <106574.rc692500365@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r692500365
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -0,0 +1,340 @@
> [...]
> +  # Note: datasets will be created from shorter to longer names as a simple topo-sort
> +  datasets ? {
> +    "${rootPoolName}/system/root".mount = "/";
> +    "${rootPoolName}/system/var".mount = "/var";
> +    "${rootPoolName}/local/nix".mount = "/nix";
> +    "${rootPoolName}/user/home".mount = "/home";
> +    "${bootPoolName}/boot".mount = "/boot";
> +  }

These really scream "we should be evaluated through a small modules system implementation".

Overriding only one option in one of the arguments is harder than it should be.
