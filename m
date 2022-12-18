From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: BindMount certificate paths
Date: Sun, 18 Dec 2022 17:56:46 +0000
Message-ID: <206719.rc1051641906@nixpkgs.nixlore.dev>
In-Reply-To: <206719.patch.48d18cddc46c@nixpkgs.nixlore.dev>
References: <206719@nixpkgs.nixlore.dev> <206719.patch.48d18cddc46c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206719#discussion_r1051641906
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -224,6 +225,7 @@ in
>          Group = "kanidm";
>  
>          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +        BindReadOnlyPaths = defaultServiceConfig.BindReadOnlyPaths ++ certPaths;

Could we use `lib.mkMerge` for the attrset instead of `//`? That would make this construct obsolete.
