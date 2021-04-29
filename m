From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 29 Apr 2021 23:44:18 +0000
Message-ID: <119719.rc623495399@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615518401@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615518401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623495399
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +
> +    with open('${cfg.seahubSecretKeyFile}') as f:
> +        SECRET_KEY = f.readline().rstrip()
> +
> +    ${cfg.seahubExtraConf}
> +  '';
> +
> +  seafRoot = "/var/lib/seafile"; # hardcode it due to dynamicuser

You  would have to discuss that with the `systemd` folks... this has nothing to do with NixOS and isn't in any way under our control. If I had to imagine I might guess it has to do with decades of convention and `/var`...

Keep in mind you can always symlink...
