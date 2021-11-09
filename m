From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 17:11:47 +0000
Message-ID: <144253.rc745834536@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc745790365@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc745790365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745834536
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/cppe/default.nix b/pkgs/development/libraries/science/chemistry/cppe/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
> +
> +  meta = with lib; {
> +    description = "C++ and Python library for Polarizable Embedding";
> +    homepage = "https://github.com/maxscheurer/cppe";
> +    license = licenses.lgpl3Only;
> +    platforms = platforms.linux;

Not tested and there seems to be no clear rule how to deal with this? I've changed to `[ "x86_64-linux" "x86_64-darwin" ]` for all, but it would likely also run with `aarch64` stuff (at least I don't see any reason why it shouldn't. What do you think?
