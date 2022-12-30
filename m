From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: add systemd.user.tmpfiles.rules, systemd.user.tmpfiles.users.<name>.rules
Date: Fri, 30 Dec 2022 15:52:23 +0000
Message-ID: <207468.rc1059439394@nixpkgs.nixlore.dev>
In-Reply-To: <207468.patch.34ad8447c3d8@nixpkgs.nixlore.dev>
References: <207468@nixpkgs.nixlore.dev> <207468.patch.34ad8447c3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207468#discussion_r1059439394
X-GitHub-Login: flokli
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

I think this per-user is a bit confusing. 

The `systemd.user.tmpfiles` option will apply for /all/ regular users at once, so it's explicitly not possible to only do it for `alice` or `bob`.
