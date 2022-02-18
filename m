From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Switch to default systemd-nspawn behaviour
Date: Fri, 18 Feb 2022 23:51:20 +0000
Message-ID: <157278.rc810405438@nixpkgs.nixlore.dev>
In-Reply-To: <157278.patch.57fc08cfdbd1@nixpkgs.nixlore.dev>
References: <157278@nixpkgs.nixlore.dev> <157278.patch.57fc08cfdbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157278#discussion_r810405438
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -174,6 +174,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - MultiMC has been replaced with the fork PolyMC due to upstream developers being hostile to 3rd party package maintainers. PolyMC removes all MultiMC branding and is aimed at providing proper 3rd party packages like the one contained in Nixpkgs. This change affects the data folder where game instances and other save and configuration files are stored. Users with existing installations should rename `~/.local/share/multimc` to `~/.local/share/polymc`. The main config file's path has also moved from `~/.local/share/multimc/multimc.cfg` to `~/.local/share/polymc/polymc.cfg`.
>  
> +- `systemd-nspawn@.service` settings reverted to default systemd behaviour by activating user namespaces.

```suggestion
- `systemd-nspawn@.service` settings have been reverted to the default systemd behaviour. User namespaces are now activated by default. If you want to keep running nspawn containers without user namespaces you need to set `systemd.nspawn.<name>.execConfig.PrivateUsers = false`
```
