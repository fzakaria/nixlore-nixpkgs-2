From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Wed, 25 Aug 2021 03:03:31 +0000
Message-ID: <106574.rc695356020@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc695353083@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc695353083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r695356020
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -0,0 +1,331 @@
> [...]
> +    in
> +      lib.concatMapStringsSep "\n" cmd sorted;
> +
> +  mountDatasets =
> +    let
> +      datasetlist = lib.mapAttrsToList lib.nameValuePair datasets;
> +      mounts = lib.filter ({ value, ... }: value ? "mount") datasetlist;
> +      sorted = lib.sort (left: right: (lib.stringLength left.value.mount) < (lib.stringLength right.value.mount)) datasetlist;

Oh nice catch!
