From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firectl: 0.1.0 -> unstable-2022-03-01
Date: Fri, 22 Apr 2022 12:13:16 +0000
Message-ID: <169054.rc856169849@nixpkgs.nixlore.dev>
In-Reply-To: <169054.rc855825163@nixpkgs.nixlore.dev>
References: <169054@nixpkgs.nixlore.dev> <169054.rc855825163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169054#discussion_r856169849
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/firectl/default.nix b/pkgs/applications/virtualization/firectl/default.nix
> @@ -2,18 +2,18 @@
> [...]
>  buildGoModule rec {
>    pname = "firectl";
> -  version = "0.1.0";
> -
> -  patches = [ ./gomod.patch ];
> +  # The latest upstream 0.1.0 is incompatible with firecracker
> +  # v0.1.0. See issue: https://github.com/firecracker-microvm/firectl/issues/82
> +  version = "0.1.0-9f1b639a";

Thank you for the great feedback! I'll update the version number to `unstable-YYYY-MM-DD`, since that looks to be more widely used.
