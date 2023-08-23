From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgres-lsp: init at unstable-2023-08-08
Date: Wed, 23 Aug 2023 15:12:18 +0000
Message-ID: <250982.rc1303171997@nixpkgs.nixlore.dev>
In-Reply-To: <250982.patch.9845d9b1e731@nixpkgs.nixlore.dev>
References: <250982@nixpkgs.nixlore.dev> <250982.patch.9845d9b1e731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250982#discussion_r1303171997
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/postgres-lsp/default.nix b/pkgs/development/tools/language-servers/postgres-lsp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';

Can we add an issue upstream that they should add the `Cargo.lock` file to their repository?
