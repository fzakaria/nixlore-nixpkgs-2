From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Wed, 30 Dec 2020 22:01:54 +0000
Message-ID: <104419.rc550339268@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc550202885@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc550202885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r550339268
X-GitHub-Login: otavio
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

Thanks @Infinisil for the review. For now, we need to use root but I'll investigate if in the future we can drop the capabilities.
