From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sat, 26 Dec 2020 01:34:34 +0000
Message-ID: <104419.rc548930064@nixpkgs.nixlore.dev>
In-Reply-To: <104419.patch.06edbabe06c4@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.patch.06edbabe06c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r548930064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        ExecStart = "${pkgs.shellhub-agent}/bin/agent";
> +      };
> +    };
> +
> +    environment.systemPackages = [ pkgs.shellhub-agent ];

I would also expose this as an option `services.shellhub-agent.package`, so that people can override the version with a specific version that they may need
