From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix ShellCheck issue
Date: Sat, 10 Jun 2023 22:39:30 +0000
Message-ID: <236752.rc1225632100@nixpkgs.nixlore.dev>
In-Reply-To: <236752.rc1225160281@nixpkgs.nixlore.dev>
References: <236752@nixpkgs.nixlore.dev> <236752.rc1225160281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236752#discussion_r1225632100
X-GitHub-Login: l0b0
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

Agreed, but irrelevant for this PR. I'd love to spend more time improving other aspects of nixpkgs Bash code, but keeping the PRs simple and focused is going to have to take priority.
