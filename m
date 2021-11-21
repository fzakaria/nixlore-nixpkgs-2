From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Sun, 21 Nov 2021 12:20:43 +0000
Message-ID: <144553.rc753791724@nixpkgs.nixlore.dev>
In-Reply-To: <144553.rc753717668@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.rc753717668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r753791724
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,142 @@
> [...]
> +        documentation = [ "https://gitlab.com/famedly/conduit/" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = lib.mkMerge ([
> +          { CONDUIT_CONFIG = configFile; }
> +          cfg.extraEnvironment
> +        ]);
> +        serviceConfig = {
> +          DynamicUser = true;

Thanks for the diff. I suggest we put this on the backlog and open that topic in a new PR once this one is merged. (Remember, the PR has already been split into multiple parts to get things going at all)
