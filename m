From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 19:02:43 +0000
Message-ID: <219166.rc1128415421@nixpkgs.nixlore.dev>
In-Reply-To: <219166.rc1127268271@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.rc1127268271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1128415421
X-GitHub-Login: doronbehar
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

> I have the feeling that writing this into a script file will make things more manageable

I think this is more elegant this way. In any case, I think this should also be the maintainer's decision.
