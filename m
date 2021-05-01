From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: prefer 'install' over 'touch/chmod/mkdir/chgrp'
Date: Sat, 01 May 2021 15:33:11 +0000
Message-ID: <121395.rc624525860@nixpkgs.nixlore.dev>
In-Reply-To: <121395.patch.5d47dc750fa3@nixpkgs.nixlore.dev>
References: <121395@nixpkgs.nixlore.dev> <121395.patch.5d47dc750fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121395#discussion_r624525860
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
> @@ -44,19 +44,10 @@ let
> [...]
> -                mkdir -m 0770 -p ${suppl.userControlled.socketDir}
> -                chgrp ${suppl.userControlled.group} ${suppl.userControlled.socketDir}
> -            fi
> -
> -            if test "$(stat --printf '%G' ${suppl.userControlled.socketDir})" != "${suppl.userControlled.group}"; then
> -                echo "ERROR: bad ownership on ${suppl.userControlled.socketDir}" >&2
> -                exit 1
> -            fi

Is there a downside to overwriting the group of an existin directory? Maybe we should keep this but put it before the `install`.
