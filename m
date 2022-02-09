From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Wed, 09 Feb 2022 22:08:01 +0000
Message-ID: <143134.rc803129544@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r803129544
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +      serviceConfig = defaultServiceConfig // {
> +        StateDirectory = "kanidm";
> +        StateDirectoryMode = "0700";
> +        ExecStart = "${pkgs.kanidm}/bin/kanidmd server -c ${serverConfigFile}";
> +        ExecPreStart = ''
> +          ${pkgs.kanidm}/bin/kanidmd domain_name_change \
> +            -c ${serverConfigFile} \
> +            -n ${cfg.ensureDomainName}

This is still a bit iffy. I ran into the problem that example.com was preconfigured and domain change would fail while my origin wasn't below example.com.
