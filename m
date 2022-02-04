From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 08:33:22 +0000
Message-ID: <158089.rc799256819@nixpkgs.nixlore.dev>
In-Reply-To: <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799256819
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

I think this was done while I was trying to figure out the errors `go generate` gave me when I didn't squash `GOFLAGS` (i.e. I was missing the  'GOFLAGS=""` below).

Double check if this is actually still necessary. I think maybe it is because `go generate` does a `go run` internally, which probably needs access to modules? Still, something to double check.
