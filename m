From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 13:54:27 +0000
Message-ID: <91674.rc553340284@nixpkgs.nixlore.dev>
In-Reply-To: <91674.r563496793@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.r563496793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553340284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/system-libuv.patch b/pkgs/applications/audio/zynaddsubfx/system-libuv.patch
> @@ -0,0 +1,113 @@
> [...]
> + 	ruby ./rebuild-fcache.rb
> + 	cd deps/nanovg/src   && $(CC) nanovg.c -c -fPIC
> +@@ -10,12 +5,12 @@ all:
> + #	cd deps/pugl         && python2 ./waf configure --no-cairo --static
> + 	cd deps/pugl         && python2 ./waf configure --no-cairo --static --debug
> + 	cd deps/pugl         && python2 ./waf
> +-	cd src/osc-bridge    && CFLAGS="-I ../../deps/$(UV_DIR)/include " make lib
> ++	cd src/osc-bridge    && make lib

We should not call make directly like this because it does not adhere to $NIX_BUILD_CORES
