From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Wed, 25 Aug 2021 02:54:48 +0000
Message-ID: <106574.rc695353083@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.076f6e2d9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r695353083
X-GitHub-Login: ElvishJerricco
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

Was this line meant to refer to `mounts` rather than `datasetlist`?
