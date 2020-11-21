From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: fixing the 'xdg-dbus-proxy' dependency
Date: Sat, 21 Nov 2020 14:56:58 +0000
Message-ID: <104487.rc528205005@nixpkgs.nixlore.dev>
In-Reply-To: <104487.patch.ffeb2af9209b@nixpkgs.nixlore.dev>
References: <104487@nixpkgs.nixlore.dev> <104487.patch.ffeb2af9209b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104487#discussion_r528205005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firejail/default.nix b/pkgs/os-specific/linux/firejail/default.nix
> @@ -25,6 +25,11 @@ stdenv.mkDerivation {
>      substituteInPlace etc/firejail.config --replace \
>        '# follow-symlink-as-user yes' \
>        'follow-symlink-as-user no'
> +
> +    # Fix the path to 'xdg-dbus-proxy' hardcoded in the 'common.h' file
> +    substituteInPlace src/include/common.h --replace \
> +      '/usr/bin/xdg-dbus-proxy' \
> +      '${xdg-dbus-proxy}/bin/xdg-dbus-proxy'

```suggestion
    substituteInPlace src/include/common.h \
      --replace '/usr/bin/xdg-dbus-proxy' '${xdg-dbus-proxy}/bin/xdg-dbus-proxy'
```

Just a minor nitpick. Otherwise LGTM.
