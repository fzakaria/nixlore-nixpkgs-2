From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 02:12:39 +0000
Message-ID: <219166.rc1127268271@nixpkgs.nixlore.dev>
In-Reply-To: <219166.patch.3966519d12be@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.patch.3966519d12be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1127268271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -1,33 +1,101 @@
> [...]
> +              export DICPATH=$DICPATH''${DICPATH:+:}$HDIR
> +          fi
> +      done
> +    '')
> +  ] ++ lib.optionals dbusVerify [
> +    # If no dbus is running, start a dedicated dbus daemon
> +    "--run" (lib.escapeShellArg ''
> +      if ! ( test -n "$DBUS_SESSION_BUS_ADDRESS" ); then

I have the feeling that writing this into a script file will make things more manageable
