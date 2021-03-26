From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Fri, 26 Mar 2021 11:33:16 +0000
Message-ID: <116107.rc602210155@nixpkgs.nixlore.dev>
In-Reply-To: <116107.patch.55c7cb3d3124@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.patch.55c7cb3d3124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r602210155
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -50,28 +77,66 @@ in {
> [...]
> +      serverArgs = with cfg; escapeShellArgs ([
> +        "--serve"
> +        "--host=${host}"
> +        "--port=${toString port}"
> +        "--capabilities=${capabilityString}"
> +        (optionalString (cfg.baseUrl != null) "--base-url=${cfg.baseUrl}")
> +        (optionalString (cfg.serveApi) "--serve-api")
> +      ] ++ (map (f: "--file=${stateDir}/${f}") cfg.journalFiles)

I would have expected that you only need to set -f once, in case somebody is wondering too. But this is correct. -f for each file.
