From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-pages: 5.13 -> 6.05, update build process
Date: Wed, 13 Dec 2023 08:23:14 +0000
Message-ID: <260065.rc1425000548@nixpkgs.nixlore.dev>
In-Reply-To: <260065.rc1424710469@nixpkgs.nixlore.dev>
References: <260065@nixpkgs.nixlore.dev> <260065.rc1424710469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260065#discussion_r1425000548
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/man-pages/default.nix b/pkgs/data/documentation/man-pages/default.nix
> @@ -1,15 +1,34 @@
> [...]
> +    # troff warnings cause the build to fail
> +    # (see the `groff_man_ignore_grep` make variable and
> +    # the `_CATMAN_MAN_set` build target in share/mk/build/catman.mk)
> +
> +    # Append .* to man.ignore.grep to effectively ignore groff errors
> +    echo ".*" >> share/lint/groff/man.ignore.grep
> +  '';
> +

disabling `buildPhase` should be done with `dontBuild = true`
