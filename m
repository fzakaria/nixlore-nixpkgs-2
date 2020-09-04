From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Fri, 04 Sep 2020 00:39:03 +0000
Message-ID: <96830.rc483323958@nixpkgs.nixlore.dev>
In-Reply-To: <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.patch.b381aacbba16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483323958
X-GitHub-Login: aanderse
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

Please add note about how the value should be have "file://" as a prefix to avoid storing secrets in the nix store. Additionally please add a check `warnings` which confirms that `cfg.unifi.pass` starts with `"file://"` and alerts the user they have made a terrible mistake otherwise.
