From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Sun, 09 Oct 2022 13:53:19 +0000
Message-ID: <193216.rc990791972@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc986771675@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc986771675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r990791972
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.nix b/nixos/modules/services/blockchain/nimbus/beacon-node.nix
> @@ -0,0 +1,236 @@
> [...]
> +      { assertion = builtins.elem cfg.log.format ["auto" "colors" "nocolors" "json"];
> +        message = "Nimbus beacon node invalid log format: ${cfg.log.format}"; }
> +    ];
> +
> +    users.users = optionalAttrs (cfg.service.user == "nimbus") {
> +      nimbus = {
> +        group = cfg.service.group;
> +        home = cfg.dataDir;

No, there is no harm.

*My* preference is to leave it out if not required, but that is just a preference. Your call.
