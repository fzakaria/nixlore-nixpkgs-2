From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 01:26:13 +0000
Message-ID: <119719.rc663588241@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619719617@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619719617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663588241
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +  };
> +
> +  ###### Implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."seafile/ccnet.conf".source = ccnetConf;

> Another option is to store the config files in /var/lib/seafile so that secrets can be substituted into them with envsubst.

Oh thanks for the reminder. I indeed intend to extend this module with mysql database support, which indeed requires specifying secrets in config files. Is it possible to maintain the secret confidentiality by setting `environment.etc.<name>.mode` and `environment.etc.<name>.user` accordingly? IMHO secrets need to be substituted at service start time, because I know of no way to read the secrets from file at activation time.

If that is not possible in any sensible way, I need to ask you for the move to keeping config in the state dir. At last my PR on mysql support would need to include such a change otherwise.
