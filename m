From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: 20190314 -> 20230225
Date: Mon, 20 Mar 2023 00:33:21 +0000
Message-ID: <220888.rc1141515755@nixpkgs.nixlore.dev>
In-Reply-To: <220888.patch.af314cf59af8@nixpkgs.nixlore.dev>
References: <220888@nixpkgs.nixlore.dev> <220888.patch.af314cf59af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220888#discussion_r1141515755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ln -s -f ${freetype}/lib/libfreetype.so     $out/lib/${pname}/freetype6.so
> +  '';
> +
> +  postFixup = ''
> +    sh -c '. ./packaging/functions.sh; install_linux_shortcuts . "" "$out/lib/${pname}" "$out/.bin-unwrapped" "$out/share" "${version}" cnc d2k ra'
> +
> +    # Create Nix wrappers to the application scripts which setup the needed environment
> +    for bin in $(find $out/.bin-unwrapped -type f); do

Why do we move the unwrapped binaries into that extra directory and not have them next to the executables like normally?
