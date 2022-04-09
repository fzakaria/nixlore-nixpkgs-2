From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: update ldflags
Date: Sat, 09 Apr 2022 07:18:50 +0000
Message-ID: <167960.rc846592656@nixpkgs.nixlore.dev>
In-Reply-To: <167960.rc846585162@nixpkgs.nixlore.dev>
References: <167960@nixpkgs.nixlore.dev> <167960.rc846585162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167960#discussion_r846592656
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/talosctl/default.nix b/pkgs/applications/networking/cluster/talosctl/default.nix
> @@ -26,16 +26,20 @@ buildGoModule rec {
> [...]
> +      "-X ${imagesPkgs}.Username=siderolabs" # USERNAME
>        "-X ${imagesPkgs}.Registry=ghcr.io" # REGISTRY
>        "-X ${mgmtHelpersPkg}.ArtifactsPath=_out" # ARTIFACTS
> +      "-s"
> +      "-w"
>      ];
>  
> +  CGO_ENABLED = 0;

Yeah but IIRC something changed with cgo recently, some upstreams have been re-enabling it so I'll leave it unset for now.
