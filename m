From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayprompt: init at 2022-09-23
Date: Mon, 08 May 2023 05:03:04 +0000
Message-ID: <193071.rc1187025842@nixpkgs.nixlore.dev>
In-Reply-To: <193071.patch.738e9211aef0@nixpkgs.nixlore.dev>
References: <193071@nixpkgs.nixlore.dev> <193071.patch.738e9211aef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193071#discussion_r1187025842
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wayprompt/default.nix b/pkgs/tools/security/wayprompt/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  preBuild = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    zig build --prefix $out
> +    ln -sf wayprompt $out/bin/pinentry-wayprompt

Would be good to also add symlinks for `hiprompt-wayprompt` and `wayprompt-cli`
