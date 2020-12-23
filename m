From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-linux-client: init at unstable-2017-10-27
Date: Wed, 23 Dec 2020 12:31:09 +0000
Message-ID: <107450.rc547936213@nixpkgs.nixlore.dev>
In-Reply-To: <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
References: <107450@nixpkgs.nixlore.dev> <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107450#discussion_r547936213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/remarkable-linux-client/default.nix b/pkgs/applications/office/remarkable-linux-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ stdenv.cc.cc.lib libGLU libGL libsForQt512.karchive
> +                  qtbase qtdeclarative qtsvg qtbase qtwebsockets
> +                  qtquickcontrols qtquickcontrols2 qtgraphicaleffects ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,lib}
> +    cp reMarkable $out/bin
> +    cp libpdfium.so.1 $out/lib

Do we need a symlink from libpdfium.so to libpdfium.so.1?
