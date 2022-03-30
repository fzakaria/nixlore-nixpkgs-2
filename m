From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu.plugins: init at 6.2.0
Date: Wed, 30 Mar 2022 23:59:45 +0000
Message-ID: <165762.rc839058051@nixpkgs.nixlore.dev>
In-Reply-To: <165762.patch.e3e468467d3f@nixpkgs.nixlore.dev>
References: <165762@nixpkgs.nixlore.dev> <165762.patch.e3e468467d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165762#discussion_r839058051
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
>  
>    dontUseMesonConfigure = true; # meson's configurePhase isn't compatible with qemu build
>  
> -  outputs = [ "out" "ga" ];
> +  outputs = [ "out" "ga" ] ++ lib.optionals stdenv.isLinux [ "plugins" ];

Please add a top-level `pluginsSupport` option so the implementation is clearer.  ~Additionally, I think it would be better to default to `!stdenv.isDarwin`, as I don't see anything that would stop the plugins building for e.g. NetBSD.~ Actually, an even more correct check would be `stdenv.hostPlatform.linker != "cctools"` — that way we're checking specifically for the linker used on macOS that doesn't support the `-soname` argument.
