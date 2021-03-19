From: "thmzlt" <thmzlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.8.2 -> 0.10.0
Date: Fri, 19 Mar 2021 12:02:22 +0000
Message-ID: <116794.rc597623817@nixpkgs.nixlore.dev>
In-Reply-To: <116794.rc597622228@nixpkgs.nixlore.dev>
References: <116794@nixpkgs.nixlore.dev> <116794.rc597622228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116794#discussion_r597623817
X-GitHub-Login: thmzlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -1,26 +1,38 @@
> [...]
> +let
> +  fluxVersion = "0.10.0";
> +
> +  manifests = fetchzip {
> +    url = "https://github.com/fluxcd/flux2/releases/download/v${fluxVersion}/manifests.tar.gz";
> +    sha256 = "Der1Ud27eIV450KkxDTF2frmeKEHKsg6vJgdXE+3548=";
> +    stripRoot = false;
> +  };

The manifests are now embedded in the Flux binary since v0.9.0.
