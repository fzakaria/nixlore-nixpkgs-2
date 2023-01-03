From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: add systemd.user.tmpfiles.rules, systemd.user.tmpfiles.users.<name>.rules
Date: Tue, 03 Jan 2023 09:15:12 +0000
Message-ID: <207468.rc1060391104@nixpkgs.nixlore.dev>
In-Reply-To: <207468.rc1059439394@nixpkgs.nixlore.dev>
References: <207468@nixpkgs.nixlore.dev> <207468.rc1059439394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207468#discussion_r1060391104
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -93,6 +107,42 @@ in {
> [...]
> +          {manpage}`tmpfiles.d(5)`
> +          for the exact format.
> +        '';
> +      };
> +
> +      users = mkOption {
> +        description = mdDoc ''
> +          Per-user rules for creation, deletion and cleaning of volatile and

You mean the descriptions? Because `systemd.user.tmpfiles.rules` affects all users, but `systemd.user.tmpfiles.users.$USER.rules` only `$USER`.
