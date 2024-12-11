From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/flakeAutoUpgrade: init
Date: Wed, 11 Dec 2024 08:07:43 +0000
Message-ID: <229085.rc1879569207@nixpkgs.nixlore.dev>
In-Reply-To: <229085.patch.fbb32d1e3e94@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev> <229085.patch.fbb32d1e3e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085#discussion_r1879569207
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
> @@ -0,0 +1,295 @@
> [...]
> +        ''}
> +        ${cfg.updateScript}
> +        ${mkBuilds cfg.buildAttributes}
> +        ${lib.optionalString cfg.failLogInCommitMsg ''
> +          oldmessage=$(${pkgs.git}/bin/git log -n1 --pretty=%B)
> +          faillog=$(cat fail.log | ${pkgs.gawk}/bin/awk '{print $0 " failed"}')
> +          ${pkgs.git}/bin/git commit --amend -m "$(echo $oldmessage; printf "\n\n"; echo $faillog)"
> +        ''}

So.. will it always push the update, even if part of the build failed? That seems odd to me.
It would also be good to describe what the updater really does in the option description.
