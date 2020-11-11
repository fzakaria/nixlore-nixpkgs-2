From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Wed, 11 Nov 2020 05:52:29 +0000
Message-ID: <98455.rc521128030@nixpkgs.nixlore.dev>
In-Reply-To: <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev> <98455.patch.d05a1ab1e4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#discussion_r521128030
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -170,47 +181,56 @@ in {
> [...]
>          users = mkIf (cfg.user == "syncoid") {
>            syncoid = {
>              group = cfg.group;
>              isSystemUser = true;
> +            # For syncoid to be able to create /var/lib/syncoid/.ssh/
> +            # and to use custom ssh_config or known_hosts.
> +            home = "/var/lib/syncoid";
> +            createHome = true;

I'd prefer `StateDirectory = "syncoid"` in the systemd service. I think it is the more idiomatic way of doing it.

For my use case, I actually preferred not having a stateful `known_hosts` file because it makes it harder to change host keys (I normally manage them declaratively but now I would also have to manually edit `/var/lib/syncoid/.ssh/known_hosts` as well). I'm fine with this change though if it helps your use case.
