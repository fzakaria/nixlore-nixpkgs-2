From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 22:04:48 +0000
Message-ID: <223932.rc1153833761@nixpkgs.nixlore.dev>
In-Reply-To: <223932.rc1153667700@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev> <223932.rc1153667700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#discussion_r1153833761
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

Yes. The point is to *not* mount the user's home directory itself. We only need to create the directory, we don't need to mount the user's home directory there. There's a lot of set ups where that's mounted by some mechanism when the user logs in, not when the system starts up.
