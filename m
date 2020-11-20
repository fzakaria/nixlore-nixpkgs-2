From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: don't prompt for passwords when mutableUsers = false
Date: Fri, 20 Nov 2020 13:59:34 +0000
Message-ID: <104343.rc527708129@nixpkgs.nixlore.dev>
In-Reply-To: <104343.rc527500215@nixpkgs.nixlore.dev>
References: <104343@nixpkgs.nixlore.dev> <104343.rc527500215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104343#discussion_r527708129
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -200,7 +200,7 @@ fi
>  # Ask the user to set a root password, but only if the passwd command
>  # exists (i.e. when mutable user accounts are enabled).
>  if [[ -z $noRootPasswd ]] && [ -t 0 ]; then
> -    if nixos-enter --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
> +    if jq -e '.mutableUsers' "$system/users-groups.json" > /dev/null; then
>          set +e
>          nixos-enter --root "$mountPoint" -c 'echo "setting root password..." && /nix/var/nix/profiles/system/sw/bin/passwd'

That should probably be a feature ticket and second PR, since it is adding new behavior -- and not necessarily trivial behavior, either, since:

* a reasonable implementation might should also work with subsequently added users, after installation
* it should work in a headless environment without a tty
