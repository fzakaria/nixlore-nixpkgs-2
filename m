From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Wed, 30 Dec 2020 13:55:36 +0000
Message-ID: <104419.rc550202885@nixpkgs.nixlore.dev>
In-Reply-To: <104419.patch.06edbabe06c4@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.patch.06edbabe06c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r550202885
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +      environment.SERVER_ADDRESS = cfg.server;
> +      environment.PRIVATE_KEY = cfg.privateKey;
> +      environment.TENANT_ID = cfg.tenantId;
> +
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        ExecStart = "${cfg.package}/bin/agent";

This runs the service as root. Is this required? If it is, then I suggest explicitly setting `User = "root"` and adding a comment why it's necessary. It may also be possible to not require root, but just some special capabilities, in which case you could try `DynamicUser = true` and `AmbientCapabalities`/`CapabilityBoundingSet` (see other modules for examples).
