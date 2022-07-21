From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensm: init at 0.0.2
Date: Thu, 21 Jul 2022 22:46:30 +0000
Message-ID: <182296.rc927157739@nixpkgs.nixlore.dev>
In-Reply-To: <182296.rc926820563@nixpkgs.nixlore.dev>
References: <182296@nixpkgs.nixlore.dev> <182296.rc926820563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182296#discussion_r927157739
X-GitHub-Login: viraptor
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

Added, thanks.
