From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Sun, 28 Jun 2020 00:04:29 +0000
Message-ID: <91649.rc446581135@nixpkgs.nixlore.dev>
In-Reply-To: <91649.patch.0d8e933fa563@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev> <91649.patch.0d8e933fa563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#discussion_r446581135
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -201,6 +201,16 @@ in {
>            excluded_interfaces = [ "lo" "lo0" ]; } ];
>        };
>      };
> +
> +    permissions = mkOption {
> +      description = "User and group permissions for datadog-agent";
> +      type = types.attrs;

Please use a submodule so the type documents itself or switch to flat options instead of this nested approach.
