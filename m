From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 08:29:42 +0000
Message-ID: <158089.rc799254379@nixpkgs.nixlore.dev>
In-Reply-To: <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799254379
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -43,19 +46,27 @@ with lib;
> [...]
>  
> -  k3sCNIVersion = "0.9.1-k3s1";   # taken from ./scripts/version.sh at VERSION_CNIPLUGINS
> +  # taken from ./scripts/version.sh VERSION_CNIPLUGINS https://github.com/k3s-io/k3s/blob/v1.23.3%2Bk3s1/scripts/version.sh#L45
> +  k3sCNIVersion = "0.9.1-k3s1";
>    k3sCNISha256 = "1327vmfph7b8i14q05c2xdfzk60caflg1zhycx0mrf3d59f4zsz5";
>  
> +  # taken from go.mod, the 'github.com/containerd/containerd' line
> +  containerdVersion = "1.5.9-k3s1";

As of 1.23, containerd is no longer part of the multicall k3s-server binary, and is now its own binary.
That means we get another version + sha to track :grimacing: 

See https://github.com/k3s-io/k3s/blob/v1.23.3%2Bk3s1/docs/adrs/002-standalone-containerd.md#context
