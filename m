From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Replace uses of `replace-literal` with `replace-secret` to avoid leaking secrets
Date: Fri, 14 May 2021 05:33:52 +0000
Message-ID: <121708.rc632296569@nixpkgs.nixlore.dev>
In-Reply-To: <121708.patch.38398fade129@nixpkgs.nixlore.dev>
References: <121708@nixpkgs.nixlore.dev> <121708.patch.38398fade129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121708#discussion_r632296569
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -713,11 +710,12 @@ in
> [...]
>                }
> -              install -T -m 0400 -o discourse ${discourseConf} /run/discourse/config/discourse.conf
> +              install -T -m 0600 -o discourse ${discourseConf} /run/discourse/config/discourse.conf
>                ${mkSecretReplacement cfg.database.passwordFile}
>                ${mkSecretReplacement cfg.mail.outgoing.passwordFile}
>                ${mkSecretReplacement cfg.redis.passwordFile}
>                ${mkSecretReplacement cfg.secretKeyBaseFile}
> +              chmod 0400 /run/discourse/config/discourse.conf

This change too perhaps is worth merging, but should at least come in a separate commit.
