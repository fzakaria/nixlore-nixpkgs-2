From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viw: init at 20171029
Date: Tue, 25 Aug 2020 14:59:36 +0000
Message-ID: <96285.rc476517318@nixpkgs.nixlore.dev>
In-Reply-To: <96285.patch.1b4c4193c6e2@nixpkgs.nixlore.dev>
References: <96285@nixpkgs.nixlore.dev> <96285.patch.1b4c4193c6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96285#discussion_r476517318
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/viw/default.nix b/pkgs/applications/editors/viw/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  buildInputs = [ ncurses ];
> +
> +  buildPhase = "CC=cc make build";
> +  checkPhase = ''
> +    make -C tests test-command test-buffer test-state
> +  '';

See `makeFlags` but for checks use `checkFlags`.
