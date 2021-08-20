From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Fri, 20 Aug 2021 17:06:38 +0000
Message-ID: <106574.rc693096119@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692500365@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692500365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r693096119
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

I think deleting defaults here would help. Especially since it also better demonstrates "this is for internal use, external users have to do so much more to make it work just right at the moment".
