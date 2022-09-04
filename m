From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcmu-runner: init at unstable-2022-02-21
Date: Sun, 04 Sep 2022 22:34:15 +0000
Message-ID: <189734.rc962378208@nixpkgs.nixlore.dev>
In-Reply-To: <189734.patch.4572118db03a@nixpkgs.nixlore.dev>
References: <189734@nixpkgs.nixlore.dev> <189734.patch.4572118db03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189734#discussion_r962378208
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tcmu-runner/default.nix b/pkgs/os-specific/linux/tcmu-runner/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --replace " /usr/" " \''${CMAKE_INSTALL_PREFIX}/"
> +    for i in *.conf_install.cmake.in; do
> +      substituteInPlace "$i" \
> +        --replace " \"/etc" " \"\''${CMAKE_INSTALL_PREFIX}/etc"
> +    done
> +    for i in *.service; do
> +      substituteInPlace "$i" \
> +        --replace "=/usr/bin/" "=/$out/bin/"

Why not to change it to the same `CMAKE_INSTALL_*`-style vars here too?

Even better: what about patch it and send the patch to upstream developers?
