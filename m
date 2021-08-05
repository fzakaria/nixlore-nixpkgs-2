From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Thu, 05 Aug 2021 13:26:00 +0000
Message-ID: <123046.rc683450592@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc683293917@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc683293917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r683450592
X-GitHub-Login: erikarvstedt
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

@SuperSandro2000, I'd refer to YAGNI in this case and steer on the side of explicitness and simplicity.

@andir, would you consider merging this PR in its current state, given the merge conflict is resolved? I'd really love to see this getting finished.
