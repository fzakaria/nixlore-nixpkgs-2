From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 18:51:27 +0000
Message-ID: <223932.rc1153665708@nixpkgs.nixlore.dev>
In-Reply-To: <223932.patch.034ae4044941@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev> <223932.patch.034ae4044941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#discussion_r1153665708
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -749,6 +749,24 @@ in {
>          else null
>        ));
>  
> +    systemd.services = lib.flip lib.mapAttrs' config.users.users (_: user: {

I believe this unit also needs `unitConfig.DefaultDependencies = false;`
