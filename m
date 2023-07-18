From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:13:43 +0000
Message-ID: <235024.rc1266100155@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266073750@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266073750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266100155
X-GitHub-Login: de11n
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

DCGM is *very* particular about its build. Its entire build system is actually deterministic, but it uses Docker to achieve that. This makes it extremely particular about the exact build flags used for every dependency. These dependencies are built with these specific flags and I ran into build failures in other configurations. While it might be theoretically possible to find a different configuration that succeeds, this one exactly matches what upstream does in its build system so it is the most likely to succeed and have matching behavior.
