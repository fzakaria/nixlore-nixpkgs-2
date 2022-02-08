From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Tue, 08 Feb 2022 07:24:46 +0000
Message-ID: <158089.rc801330039@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc800383788@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc800383788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r801330039
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -260,32 +244,74 @@ stdenv.mkDerivation rec {
> [...]
> +  # We override most of buildPhase due to peculiarities in k3s's build.
> +  # Specifically, it has a 'go generate' which runs part of the package. See
> +  # this comment:
> +  # https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799965694
> +  # So, why do we use buildGoModule at all? For the `vendorSha256` / `go mod download` stuff primarily.
> +  buildPhase = ''
> +    # checkPhase expects this to be defined
> +    getGoDirs() {

Those changes make sense, indeed. Done, thanks!
