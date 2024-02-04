From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 04 Feb 2024 22:52:26 +0000
Message-ID: <167220.rc1477471201@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc1414745173@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc1414745173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r1477471201
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +    # The following cannot be passed to cmakeFlags directly due
> +    # to variable substitution
> +    cmakeFlags="$cmakeFlags -DYDB_INSTALL_DIR:STRING=$out/dist"
> +  '';
> +
> +  prePatch = ''
> +    # Revert any potential repo modifications to keep the release clean
> +    git reset --hard

The repo does not seem to be clean (is Nix manipulating the checked out workspace?) which breaks the mechanisms of generating the version strings baked into the build process and resulting binaries. Related to the suggested replacement of `git-describe` with a fixed string.
