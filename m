From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciel: init at 3.1.3
Date: Wed, 22 Mar 2023 13:51:49 +0000
Message-ID: <220006.rc1144849269@nixpkgs.nixlore.dev>
In-Reply-To: <220006.patch.c5ab8fd93f93@nixpkgs.nixlore.dev>
References: <220006@nixpkgs.nixlore.dev> <220006.patch.c5ab8fd93f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220006#discussion_r1144849269
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/ciel/default.nix b/pkgs/tools/package-management/ciel/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  # ciel has plugins which is actually bash scripts.
> +  # Therefore, bash is required for plugins to work.
> +  buildInputs = [ bash systemd dbus openssl libssh2 libgit2 xz zlib ];
> +
> +  patches = [
> +    # FIXME: remove patch below after https://github.com/AOSC-Dev/ciel-rs/pull/16 is merged
> +    ./0001-use-canonicalize-path-to-find-libexec.patch

just use `fetchpatch` (keep the link to upstream PR as well as the PR title in the comment)
