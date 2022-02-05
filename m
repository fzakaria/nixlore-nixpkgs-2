From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Sat, 05 Feb 2022 05:15:08 +0000
Message-ID: <158089.rc799973957@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc799256819@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc799256819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799973957
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -124,127 +139,72 @@ let
> [...]
>    pname = "k3s";
>    version = k3sVersion;
>  
> -  # `src` here is a workaround for the updateScript bot. It couldn't be empty.
> -  src = builtins.filterSource (path: type: false) ./.;
> +  src = k3sRepo;
> +  subPackages = [ "cmd/k3s" ];
> +  proxyVendor = true;

Still seems to be required. I couldn't figure out an alternative.
