From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciel: init at 3.1.3
Date: Sun, 19 Mar 2023 22:34:41 +0000
Message-ID: <220006.rc1141485603@nixpkgs.nixlore.dev>
In-Reply-To: <220006.patch.c5ab8fd93f93@nixpkgs.nixlore.dev>
References: <220006@nixpkgs.nixlore.dev> <220006.patch.c5ab8fd93f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220006#discussion_r1141485603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/ciel/default.nix b/pkgs/tools/package-management/ciel/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    patchShebangs --build ./install-assets.sh
> +  '';
> +
> +  postInstall = ''
> +    mv -v "$out/bin/ciel-rs" "$out/bin/ciel"
> +    env PREFIX="$out/" ./install-assets.sh
> +    # FIXME: remove line below after https://github.com/AOSC-Dev/ciel-rs/pull/15 merged
> +    mv -v $out/share/fish/completions $out/share/fish/vendor_completions.d

Please use installShellCompletion
