From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Tue, 04 May 2021 15:47:18 +0000
Message-ID: <120440.rc625897016@nixpkgs.nixlore.dev>
In-Reply-To: <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r625897016
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -3,90 +3,198 @@
> [...]
>            map escapeShellArg cfg.extraArgs
>          ));
>          User = "radicale";
>          Group = "radicale";
> +        StateDirectory = "radicale/collections";
> +        StateDirectoryMode = "0750";
> +        # Hardening
> +        CapabilityBoundingSet = [ "" ];

@mweinelt This is what we agreed to in https://github.com/NixOS/nixpkgs/issues/120617, right?
