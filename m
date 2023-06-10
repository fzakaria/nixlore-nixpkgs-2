From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix ShellCheck issue
Date: Sat, 10 Jun 2023 06:52:29 +0000
Message-ID: <236752.rc1225160281@nixpkgs.nixlore.dev>
In-Reply-To: <236752.patch.b95d4e37a719@nixpkgs.nixlore.dev>
References: <236752@nixpkgs.nixlore.dev> <236752.patch.b95d4e37a719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236752#discussion_r1225160281
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -104,7 +104,8 @@ while [ "$#" -gt 0 ]; do
>          fi
>          if [ "$1" != system ]; then
>              profile="/nix/var/nix/profiles/system-profiles/$1"
> -            mkdir -p -m 0755 "$(dirname "$profile")"
> +            mkdir -p "$(dirname "$profile")"

Tangential, but splitting `profile` into `profiles_dir` and `profile_name` would be a bit cleaner.
