From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nar-serve: init at 0.3.0
Date: Mon, 17 Aug 2020 12:46:34 +0000
Message-ID: <95420.rc471453639@nixpkgs.nixlore.dev>
In-Reply-To: <95420.rc471401284@nixpkgs.nixlore.dev>
References: <95420@nixpkgs.nixlore.dev> <95420.rc471401284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95420#discussion_r471453639
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
> @@ -0,0 +1,57 @@
> [...]
> +        description = ''
> +          Binary cache URL to connect to.
> +
> +          nar-serve also compatible with nix remote url style, such as:
> +          - HttpBinaryCacheStore (http://, https://) for binary caches via HTTP or HTTPS
> +          - S3BinaryCacheStore (s3://) for binary caches stored in Amazon S3
> +          - LegacySSHStore (ssh://) for implement remote builds and nix-copy-closure
> +          - SSHStore (ssh-ng://) for arbitrary Nix operations on a remote machine via the same protocol used by nix-daemon

Does `nar-serve` reimplement the store implementations? Seems better to use commands like `nix cat-nar --store <...>` since then it would support all stores automatically.
