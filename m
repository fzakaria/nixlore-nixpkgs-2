From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 01:30:19 +0000
Message-ID: <235024.rc1266073750@nixpkgs.nixlore.dev>
In-Reply-To: <235024.patch.1cdc3752a5f0@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.patch.1cdc3752a5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266073750
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  libevent-nossl = libevent.override { sslSupport = false; };
> +  libevent-nossl-static = libevent-nossl.overrideAttrs (super: {
> +    CFLAGS = "-Wno-cast-function-type -Wno-implicit-fallthrough -fPIC";
> +    CXXFLAGS = "-Wno-cast-function-type -Wno-implicit-fallthrough -fPIC";
> +    configureFlags = super.configureFlags ++ [ "--disable-shared" "--with-pic" ];
> +  });
> +
> +  jsoncpp-static = jsoncpp.override { enableStatic = true; };

why are these build flags necessary? if at all possible, it is preferable to just use dependencies as they are default packaged
