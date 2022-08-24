From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roccat-tools: Fix udev rules
Date: Wed, 24 Aug 2022 22:07:31 +0000
Message-ID: <168463.rc954339404@nixpkgs.nixlore.dev>
In-Reply-To: <168463.rc954091414@nixpkgs.nixlore.dev>
References: <168463@nixpkgs.nixlore.dev> <168463.rc954091414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168463#discussion_r954339404
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/roccat-tools/default.nix b/pkgs/os-specific/linux/roccat-tools/default.nix
> @@ -19,10 +19,16 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace "/bin/sh" "${runtimeShell}" \
> +      --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
> +      --replace "/bin/echo" "${coreutils}/bin/echo"
>    '';
>  
>    nativeBuildInputs = [ cmake pkg-config gettext ];
>    buildInputs = [ dbus dbus-glib libgaminggear libgudev lua ];
> +  runtimeDeps = [ coreutils kmod ];

I just tested locally without this line and the udev rules still appear to work, so I have pushed this change.
