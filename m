From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 08:49:08 +0000
Message-ID: <221628.rc1176207582@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176207582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/msalsdk-dbusclient/default.nix b/pkgs/development/libraries/msalsdk-dbusclient/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  libPath = lib.makeLibraryPath [ stdenv.cc.cc.lib sdbus-cpp ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib
> +    install -m 755 usr/lib/libmsal_dbus_client.so $out/lib/
> +    patchelf --set-rpath ${libPath} $out/lib/libmsal_dbus_client.so

libPath could be inlined
