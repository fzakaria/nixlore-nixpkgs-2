From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 21 Feb 2022 14:50:18 +0000
Message-ID: <161221.rc811202656@nixpkgs.nixlore.dev>
In-Reply-To: <161221.rc811101800@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.rc811101800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r811202656
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +lgl = libGL;
> +opl = openal;
> +installPhase =
> +''
> +cp $src extract.run
> +chmod +x ./extract.run
> +./extract.run --target $out
> +wrapProgram $out/heaven --prefix LD_LIBRARY_PATH : $lgl/lib:$out/bin:$opl/lib --run "cd $out"

I tried to add it to native builds. It doesn't work, program just can't find libGL.so.1. So I think it's better to let it be as it is.
