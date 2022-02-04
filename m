From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 08:31:46 +0000
Message-ID: <158089.rc799255754@nixpkgs.nixlore.dev>
In-Reply-To: <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799255754
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -124,127 +139,72 @@ let
> [...]
> +      repo = "containerd";
> +      rev = "v${containerdVersion}";
> +      sha256 = containerdSha256;
>      };
> +    vendorSha256 = null;
> +    buildInputs = [ btrfs-progs ];
> +    subPackages = [ "cmd/containerd" "cmd/containerd-shim-runc-v2" ];
> +    # TODO: version flags

(note to self) TODO
