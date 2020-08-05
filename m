From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Wed, 05 Aug 2020 21:19:34 +0000
Message-ID: <91649.rc466010499@nixpkgs.nixlore.dev>
In-Reply-To: <91649.patch.0d8e933fa563@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev> <91649.patch.0d8e933fa563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#discussion_r466010499
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -231,7 +250,7 @@ in {
>        datadog-agent = makeService {
>          description = "Datadog agent monitor";
>          preStart = ''
> -          chown -R datadog: /etc/datadog-agent
> +          chown -R ${cfg.permissions.User}: /etc/datadog-agent

Does datadog need to write to this directory? If not, you could replace this line with `serviceConfig.ConfigurationDirectory = "datadog-agent"` and drop the ([deprecated](https://github.com/NixOS/nixpkgs/issues/53852)) `serviceConfig.PermissionsStartOnly`
