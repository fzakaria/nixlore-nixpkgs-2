From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Mon, 07 Feb 2022 07:49:55 +0000
Message-ID: <158089.rc800385915@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc800384496@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc800384496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r800385915
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -260,32 +244,74 @@ stdenv.mkDerivation rec {
> [...]
> +  # So, why do we use buildGoModule at all? For the `vendorSha256` / `go mod download` stuff primarily.
> +  buildPhase = ''
> +    # checkPhase expects this to be defined
> +    getGoDirs() {
> +      :
> +    }
> +
> +    # create a workdir since we need to modify $src, but $src is RO

Yup, you're right, thanks! I was running into errors that I thought implied otherwise before, but I think I was just doing something else dumb.

Updated to remove the workdir stuff.
