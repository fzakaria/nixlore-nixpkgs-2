From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: update to gnome 43
Date: Sun, 08 Jan 2023 11:06:59 +0000
Message-ID: <209559.rc1064123192@nixpkgs.nixlore.dev>
In-Reply-To: <209559.rc1064100120@nixpkgs.nixlore.dev>
References: <209559@nixpkgs.nixlore.dev> <209559.rc1064100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209559#discussion_r1064123192
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nautilus-open-any-terminal/default.nix b/pkgs/tools/misc/nautilus-open-any-terminal/default.nix
> @@ -52,7 +52,7 @@ python3.pkgs.buildPythonPackage rec {
>      glib-compile-schemas "$out/share/glib-2.0/schemas"
>    '';
>  
> -  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-3.0";
> +  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-4";

I just noticed the miss config in my system. It was issing:
`environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";`
Now it works even without this change. So we might close it?
