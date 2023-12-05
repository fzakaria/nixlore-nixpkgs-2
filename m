From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Tue, 05 Dec 2023 01:49:39 +0000
Message-ID: <167220.rc1414745173@nixpkgs.nixlore.dev>
In-Reply-To: <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r1414745173
X-GitHub-Login: AndersonTorres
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

Why are you manipulating the git repo?
