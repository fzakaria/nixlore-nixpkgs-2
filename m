From: "maxgitt" <maxgitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Tue, 30 Jun 2020 22:51:48 +0000
Message-ID: <91649.rc448022473@nixpkgs.nixlore.dev>
In-Reply-To: <91649.rc446668952@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev> <91649.rc446668952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#discussion_r448022473
X-GitHub-Login: maxgitt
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

I understand your point. The module creates a datadog user. Therefore it would be unwise to use the module and then set the User/Group to some other user i.e. `root`. 

Then it comes down to getting the datadog user to access the `/run/user/1000/gvfs` which is owned by my user named `myorg`.
