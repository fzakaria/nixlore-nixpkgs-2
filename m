From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Sat, 01 Apr 2023 20:27:11 +0000
Message-ID: <223932.rc1155167247@nixpkgs.nixlore.dev>
In-Reply-To: <223932.rc1155165881@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev> <223932.rc1155165881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#discussion_r1155167247
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -749,6 +749,12 @@ in {
>          else null
>        ));
>  
> +    systemd.tmpfiles.rules = lib.concatLists (lib.mapAttrsToList
> +      (_: user:
> +        lib.optionals user.createHome [
> +          "d ${lib.escapeShellArg user.home} ${user.homeMode} ${user.name} ${user.group}"

Well crap. Lets hold off on this until we have a solution or at least an answer to that bug. I'll be looking into it.
