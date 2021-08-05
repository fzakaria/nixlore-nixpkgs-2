From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Thu, 05 Aug 2021 12:02:47 +0000
Message-ID: <123046.rc683388505@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc683293917@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc683293917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r683388505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -0,0 +1,197 @@
> [...]
> +  # - PATH with runtime binaries
> +  # - A temporary HOME directory for gnupg
> +  # - XDG_DATA_DIRS with test-specific fonts
> +  checkPhase = ''
> +    pushd src
> +    PATH="${path}:$PATH" HOME=$(mktemp -d) XDG_DATA_DIRS="${liberation_ttf}/share:$XDG_DATA_DIRS" pytest
> +    popd
> +  '';

As soon as we need to disable some test or directory of tests pytestCheckHook is way cleaner and easier to use. The extra postPhase does not matter. If we have hooks and functions we should use them instead of reimplementing stuff.
