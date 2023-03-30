From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 19:01:36 +0000
Message-ID: <223932.rc1153678152@nixpkgs.nixlore.dev>
In-Reply-To: <223932.rc1153667700@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev> <223932.rc1153667700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#discussion_r1153678152
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -749,6 +749,24 @@ in {
> [...]
> +          chmod ${lib.escapeShellArg user.homeMode} ${lib.escapeShellArg user.home}
> +        '';
> +
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig.Type = "oneshot";
> +
> +        unitConfig.RequiresMountsFor = [ (lib.escapeShellArg user.home) ];

Oh, also, we would want to require mount points for the parent directory of the home directory, not the home directory itself.
