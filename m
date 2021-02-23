From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpuvis: init at 20210220
Date: Tue, 23 Feb 2021 12:48:48 +0000
Message-ID: <113718.rc581007466@nixpkgs.nixlore.dev>
In-Reply-To: <113718.rc581002010@nixpkgs.nixlore.dev>
References: <113718@nixpkgs.nixlore.dev> <113718.rc581002010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113718#discussion_r581007466
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gpuvis/default.nix b/pkgs/development/tools/misc/gpuvis/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  # patch dlopen path for gtk3
> +  # python2 is wrongly added in the meson file, upstream PR: https://github.com/mikesart/gpuvis/pull/62
> +  postPatch = ''
> +    substituteInPlace src/hook_gtk3.h \
> +      --replace "libgtk-3.so" "${lib.getLib gtk3}/lib/libgtk-3.so"
> +    substituteInPlace meson.build \
> +      --replace "prog_python2 = find_program('python2')" ""

Yeah, since I sent the PR :grin: I'll update this in a bit.
