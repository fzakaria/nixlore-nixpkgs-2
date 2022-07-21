From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensm: init at 0.0.2
Date: Thu, 21 Jul 2022 15:24:10 +0000
Message-ID: <182296.rc926820563@nixpkgs.nixlore.dev>
In-Reply-To: <182296.patch.371a091cce36@nixpkgs.nixlore.dev>
References: <182296@nixpkgs.nixlore.dev> <182296.patch.371a091cce36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182296#discussion_r926820563
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lensm/default.nix b/pkgs/development/tools/lensm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    [ vulkan-headers libGL libxkbcommon ]
> +    ++ lib.optionals x11Support x11Deps
> +    ++ lib.optionals waylandSupport waylandDeps;
> +
> +  passthru.updateScript = nix-update-script { attrPath = pname; };
> +
> +  meta = with lib; {
> +    broken = stdenv.isDarwin; # unknown compilation issues

Is it possible to go into a bit more depth about what these issues are? Just so someone looking in the source doesn't just see "broken because of unknown issues" and has to compile it themselves to see.
