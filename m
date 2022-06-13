From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Mon, 13 Jun 2022 15:32:51 +0000
Message-ID: <162808.rc895862976@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc894758891@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc894758891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r895862976
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,162 @@
> [...]
> +    set -exuo pipefail
> +    umask 0077
> +    ${pkgs.yq}/bin/yq \
> +      --slurpfile overrides <(${pkgs.yq}/bin/yq . <${lib.escapeShellArg cfg.extraSettingsFile}) \
> +      < ${settingsFormat.generate "schleuder.yml" cfg.settings} \
> +      '. * $overrides[0]' \
> +      > /etc/schleuder/schleuder.yml
> +    chown schleuder /etc/schleuder/schleuder.yml

Done
