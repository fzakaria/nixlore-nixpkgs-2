From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 29 Sep 2023 14:10:53 +0000
Message-ID: <218441.rc1341417469@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1329427272@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1329427272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1341417469
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,93 @@
> [...]
> +            # If a user has multiple encrypted disks, the requests might come in different times,
> +            # so make sure to answer as many requests as we can. Once boot succeeds, other
> +            # password agents will be responsible for watching for requests.
> +            while [ -d $DIR ] && [ "$(ls -A $DIR/ask.*)" ];
> +            do
> +              for file in `ls $DIR/ask.*`; do
> +                socket="$(cat "$file" | ${pkgs.gnugrep}/bin/grep "Socket=" | cut -d= -f2)"
> +                ${pkgs.unl0kr}/bin/unl0kr | ${pkgs.systemd}/lib/systemd/systemd-reply-password 1 "$socket"

Ah, CRYPTTAB_SOURCE support was removed in https://gitlab.com/cherrypicker/unl0kr/-/commit/9f74f37d4d0bd63700e6f6927829afe4f5409438.

There is no way to set the prompt.

This will make unl0kr unsuitable for those with multiple disks with different passwords.
