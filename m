From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 16 Apr 2021 09:58:00 +0000
Message-ID: <119540.rc614717005@nixpkgs.nixlore.dev>
In-Reply-To: <119540.rc614716518@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.rc614716518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r614717005
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -315,11 +358,17 @@ fi
> [...]
> +fi
>  
>  cleanup() {
>      for ctrl in "$tmpDir"/ssh-*; do
>          ssh -o ControlPath="$ctrl" -O exit dummyhost 2>/dev/null || true
>      done
> +    if [ -n "$buildHost" -a -n "$flake" ]; then
> +        buildHostCmd rm -rf "$tmpDir"

Ah yes, the order should be switched here.
