From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Sat, 01 Apr 2023 20:13:10 +0000
Message-ID: <223932.rc1155165881@nixpkgs.nixlore.dev>
In-Reply-To: <223932.patch.034ae4044941@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev> <223932.patch.034ae4044941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#discussion_r1155165881
X-GitHub-Login: pennae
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

this is incorrect. tmpfile paths do not respect shell escaping rules, in fact the escaping rules documented in the manpage are not even correct (https://github.com/systemd/systemd/issues/26955). until that is sorted out we'd better be very careful with using tmpfiles to create arbitrary paths. user names themselves are fine, but there is no restriction on the parent directory. until systemd is fixed to actually follow its escaping rules we had better leave it as is.
