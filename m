From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 10 Oct 2022 07:46:17 +0000
Message-ID: <193216.rc990995094@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc986771675@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc986771675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r990995094
X-GitHub-Login: jakubgs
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

Unless any of the other reviewers give me a good argument against it I'll keep it, since that's what Geth service does.
