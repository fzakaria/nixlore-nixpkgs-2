From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: Allow specifying custom config file
Date: Fri, 11 Mar 2022 11:49:06 +0000
Message-ID: <163658.rc824643036@nixpkgs.nixlore.dev>
In-Reply-To: <163658.rc824578498@nixpkgs.nixlore.dev>
References: <163658@nixpkgs.nixlore.dev> <163658.rc824578498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163658#discussion_r824643036
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -45,6 +51,17 @@ in
>              '';
>            };
> 
> +          configFile = mkOption {
> +            type = nullOr path;
> +            default = null;
> +            description = ''
> +              Kea Control Agent configuration as a path, see <link xlink:href="https://kea.readthedocs.io/en/kea-${package.version}/arm/agent.html"/>.

Ah the option was incorrectly referred to in the linkend. Just pushed a fix for it, lets see if it builds now.
