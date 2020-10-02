From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandboxfs: init at 0.2.0
Date: Fri, 02 Oct 2020 06:17:39 +0000
Message-ID: <99353.rc498633398@nixpkgs.nixlore.dev>
In-Reply-To: <99353.patch.0efdbb1bc9c2@nixpkgs.nixlore.dev>
References: <99353@nixpkgs.nixlore.dev> <99353.patch.0efdbb1bc9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99353#discussion_r498633398
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sandboxfs/default.nix b/pkgs/tools/filesystems/sandboxfs/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-k303TjWG+n+/ZMmko84KJtYb7swuQ1ZJOc4Vq6aOhX0=";
> +
> +  cargoPatches = [ ./Cargo.lock.patch ];
> +
> +  buildInputs = [ fuse ];
> +  nativeBuildInputs = [ pkg-config installShellFiles ];

Nitpick, but this is the canonical order ;).

```suggestion
  nativeBuildInputs = [ pkg-config installShellFiles ];

  buildInputs = [ fuse ];
```
