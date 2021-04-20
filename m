From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 20:41:27 +0000
Message-ID: <119719.rc617017626@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615518401@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615518401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r617017626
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

Oh also something something something [JoinsNamespaceOf](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#JoinsNamespaceOf=) something something... maybe :man_shrugging:
