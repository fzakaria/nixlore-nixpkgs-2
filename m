From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firectl: 0.1.0 -> unstable-2022-03-01
Date: Fri, 22 Apr 2022 07:02:13 +0000
Message-ID: <169054.rc855825163@nixpkgs.nixlore.dev>
In-Reply-To: <169054.patch.6c87c725e2c9@nixpkgs.nixlore.dev>
References: <169054@nixpkgs.nixlore.dev> <169054.patch.6c87c725e2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169054#discussion_r855825163
X-GitHub-Login: Mindavi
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

We generally use 'unstable-<date>' as the revision number here. There's some open discussion on this, but that's still pending so not sure if you should look at that yet (https://github.com/NixOS/rfcs/pull/107).
