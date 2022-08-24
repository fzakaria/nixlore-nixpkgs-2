From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roccat-tools: Fix udev rules
Date: Wed, 24 Aug 2022 17:34:57 +0000
Message-ID: <168463.rc954091414@nixpkgs.nixlore.dev>
In-Reply-To: <168463.patch.b713dce20128@nixpkgs.nixlore.dev>
References: <168463@nixpkgs.nixlore.dev> <168463.patch.b713dce20128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168463#discussion_r954091414
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
I am not sure if that line does anything.
