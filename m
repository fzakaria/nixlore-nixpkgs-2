From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: prefer 'install' over 'touch/chmod/mkdir/chgrp'
Date: Sat, 01 May 2021 15:55:24 +0000
Message-ID: <121395.rc624528485@nixpkgs.nixlore.dev>
In-Reply-To: <121395.rc624525860@nixpkgs.nixlore.dev>
References: <121395@nixpkgs.nixlore.dev> <121395.rc624525860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121395#discussion_r624528485
X-GitHub-Login: bjornfor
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

> Is there a downside to overwriting the group of an existin directory?

I don't know. I'm not really familiar with wpa_supplicant. I tested if ACLs are preserved with `install`, and they are.

My thinking:

Old code: configure dir once and fail if group ownership differs later.
New code: configure dir always. (The code will only fail if there is insufficient permissions to configure things.)

I don't see any benefit of the old code. The new one automates something the old code would require user action to solve.
