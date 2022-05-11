From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dbus: 1.12.20 -> 1.14.0
Date: Wed, 11 May 2022 14:54:58 +0000
Message-ID: <172367.rc870418484@nixpkgs.nixlore.dev>
In-Reply-To: <172367.rc869909971@nixpkgs.nixlore.dev>
References: <172367@nixpkgs.nixlore.dev> <172367.rc869909971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172367#discussion_r870418484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -82,15 +67,16 @@ stdenv.mkDerivation rec {
> [...]
>        libSM
> -    ] ++ lib.optional enableSystemd systemd
> +    ]) ++ lib.optional enableSystemd systemd
>      ++ lib.optionals stdenv.isLinux [ audit libapparmor ];
>    # ToDo: optional selinux?
>  
>    configureFlags = [
> +    "SYSTEMCTL=${systemd}/bin/systemctl"

Should fix the eval issue.
