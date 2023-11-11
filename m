From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sat, 11 Nov 2023 16:40:44 +0000
Message-ID: <245394.rc1390251790@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1390251790
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -792,15 +786,28 @@ in
>        environment.etc."ssh/sourcehut/subdir/srht-dispatch" = {
>          # sshd_config(5): The program must be owned by root, not writable by group or others
>          mode = "0755";
> -        source = pkgs.writeShellScript "srht-dispatch" ''
> +        source = pkgs.writeShellScript "srht-dispatch-wrapper" ''
>            set -e
> +          set -x

did you still need mean to `set -x` here?
