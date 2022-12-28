From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: fix ~/.cache, ~/.config ownership
Date: Wed, 28 Dec 2022 14:27:27 +0000
Message-ID: <208089.rc1058384871@nixpkgs.nixlore.dev>
In-Reply-To: <208089.patch.ab5e4f74ef36@nixpkgs.nixlore.dev>
References: <208089@nixpkgs.nixlore.dev> <208089.patch.ab5e4f74ef36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208089#discussion_r1058384871
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -150,8 +150,9 @@ let
> [...]
>          cd "${config.users.users.${cfg.user}.home}"
> -        ${install} -d .config/borg
> -        ${install} -d .cache/borg
> +        # Create each directory separately to prevent root owned parent dirs
> +        ${install} -d .config .config/borg
> +        ${install} -d .cache .cache/borg
>        '' + optionalString (isLocalPath cfg.repo && !cfg.removableDevice) ''
>          ${install} -d ${escapeShellArg cfg.repo}

Maybe we should use `su ${cfg.user}` instead, which might fix this install line too?
