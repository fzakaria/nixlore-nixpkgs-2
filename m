From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 12:32:48 +0000
Message-ID: <120440.rc624503843@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc624502829@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc624502829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r624503843
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -84,9 +161,43 @@ in
>          ));
>          User = "radicale";
>          Group = "radicale";
> +        StateDirectory = "radicale/collections";
> +        # Hardening
> +        CapabilityBoundingSet = "";

Best case: Socket activation, if supported.
Second best: Only pass it in if `port < 1024`.

I don't think python actively requests capabilities, so you'd need to put it into `AmbientCapabilities` as well.
