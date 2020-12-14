From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Mon, 14 Dec 2020 16:53:47 +0000
Message-ID: <105877.rc542542154@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r542542154
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coquelicot/default.nix b/pkgs/development/coq-modules/coquelicot/default.nix
> @@ -1,43 +1,35 @@
> [...]
> -  src = fetchurl {
> -    url = "https://gforge.inria.fr/frs/download.php/file/${param.uid}/coquelicot-${param.version}.tar.gz";
> -    inherit (param) sha256;
> -  };
> +let
> +  fetcher = { repo, rev, sha256, ... }: let s = lib.splitString "#" rev; in
> +    fetchurl {
> +      url = "https://gforge.inria.fr/frs/download.php/file/${lib.head s}/${repo}-${lib.last s}.tar.gz";

Now available at https://gitlab.inria.fr/coquelicot/coquelicot
