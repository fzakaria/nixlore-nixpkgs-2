From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: don't implicitly map missing user groups to `nogroup`
Date: Sun, 01 Oct 2023 15:48:48 +0000
Message-ID: <258363.rc1342153557@nixpkgs.nixlore.dev>
In-Reply-To: <258363.patch.4349b88733a3@nixpkgs.nixlore.dev>
References: <258363@nixpkgs.nixlore.dev> <258363.patch.4349b88733a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258363#discussion_r1342153557
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -750,6 +752,18 @@ in {
>        { assertion = !cfg.enforceIdUniqueness || (sdInitrdUidsAreUnique && sdInitrdGidsAreUnique);
>          message = "systemd initrd UIDs and GIDs must be unique!";
>        }
> +      { assertion = usersWithoutExistingGroup == {};
> +        message =
> +          let
> +            errUsers = lib.attrNames usersWithoutExistingGroup;
> +            missingGroups = lib.unique (lib.attrValues (lib.mapAttrs (n: u: u.group) usersWithoutExistingGroup));

`mapAttrsToList`?
