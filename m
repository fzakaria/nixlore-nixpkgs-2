From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 12:47:48 +0000
Message-ID: <120440.rc624505521@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc624502829@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc624502829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r624505521
X-GitHub-Login: dotlambda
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

> Best case: Socket activation, if supported.

not yet: https://github.com/Kozea/Radicale/pull/1141

> Second best: Only pass it in if `port < 1024`.

Then we need a new service option because we shouldn't parse `settings.server.hosts`.
We can make it dependent on `bindLocalhost`.
