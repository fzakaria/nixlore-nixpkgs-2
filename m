From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 17:40:03 +0000
Message-ID: <91674.rc553480593@nixpkgs.nixlore.dev>
In-Reply-To: <91674.rc553339467@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.rc553339467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553480593
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix b/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix
> @@ -0,0 +1,114 @@
> [...]
> +  # Necessary so mruby uses `gcc` instead of `ld` for linking.
> +  # https://github.com/mruby/mruby/blob/e5b61d34f65cabfbe88f3f1709a1f9cff86585de/tasks/toolchains/gcc.rake#L25
> +  preBuild = if stdenv.isLinux then "unset LD" else null;
> +
> +  hardeningDisable = [ "fortify" ];
> +
> +  installPhase = ''
> +    mkdir -p "$out"

I noticed that we don't need this, so I removed it.
