From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Tue, 13 Jul 2021 01:24:56 +0000
Message-ID: <124055.rc668360370@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc668271575@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc668271575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r668360370
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,273 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.plausible;
> +
> +  # FIXME consider using LoadCredential as soon as it actually works.
> +  envSecrets = ''
> +    export ADMIN_USER_PWD="$(<${cfg.adminUser.passwordFile})"

Even if it had `set -e`, it would still be wrong, in the same way as the scripts of Elixir itself here:

https://github.com/elixir-lang/elixir/issues/11114
