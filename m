From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Fri, 13 Oct 2023 15:09:59 +0000
Message-ID: <259357.rc1358392492@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1358392492
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> -        defaultText = literalExpression ''
> -          "/home/''${config.${opt.user}}/.config/quassel-irc.org"
> -        '';
> -        type = types.str;
> -        description = lib.mdDoc ''
> -          The directory holding configuration files, the SQlite database and the SSL Cert.
> +          This can be used to securely store tokens and secrets outside of the world-readable Nix store.
> +          Since this file is read by systemd, it may have permission 0400 and be owned by root.

I think this should be a note

```suggestion

          ::: {.note}
          Since this file is read by systemd, it may have permission `0400` and be owned by root.
          :::
```
