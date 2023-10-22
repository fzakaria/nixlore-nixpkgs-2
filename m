From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sun, 22 Oct 2023 18:36:24 +0000
Message-ID: <245394.rc1367950845@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1367950845
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -792,15 +786,28 @@ in
> [...]
> +          '') [
> +            "keys"
> +            "shell"
> +            "update-hook"
> +          ]) ++
> +          optional cfg.hg.enable [
> +            "chown ${cfg.hg.user}:${cfg.hg.group} /var/log/sourcehut/hgsrht-keys"
> +          ]);

This seems like it would be better handled by systemd tmpfiles with age disabled.
