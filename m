From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Fri, 20 Aug 2021 15:12:14 +0000
Message-ID: <106574.rc693023750@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc692500365@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc692500365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r693023750
X-GitHub-Login: grahamc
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

We could delete all these and require the user to specify them. The only existing call site now _does_ use the module system.
