From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Sun, 06 Sep 2020 16:08:44 +0000
Message-ID: <96830.rc484087315@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483323958@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483323958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r484087315
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
> @@ -0,0 +1,227 @@
> [...]
> +          '';
> +        };
> +        pass = mkOption {
> +          type = types.str;
> +          default = "unifi";
> +          description = ''
> +            Unifi service user password.
> +            If prefixed with "file://" the password will be read from the given file.

aaah imports 😄 didn't think of that. thanks!
i got rid of the need for warnings now by only allowing password files. see https://github.com/NixOS/nixpkgs/pull/96830#issuecomment-687828987.
