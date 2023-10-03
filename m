From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Tue, 03 Oct 2023 12:39:27 +0000
Message-ID: <212119.rc1344033299@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1343805505@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1343805505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1344033299
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    elfutils
> +    zlib
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  preBuild = ''
> +    rm compiler/cmd/build.rs # requires network access

> The build production is no different. This `build.rs` script try to fetch the `bpftool` and `vmlinux` source which needs to access networks. Had to remove this since we built it in sandbox.

If you can talk with upstream about this, I think it'd be nice to have them support an environment flag or something that would allow disabling this script from downloading sources from the web.
