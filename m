From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: split derivation for bin and data files
Date: Tue, 07 Mar 2023 07:39:17 +0000
Message-ID: <219898.rc1127466911@nixpkgs.nixlore.dev>
In-Reply-To: <219898.rc1127265905@nixpkgs.nixlore.dev>
References: <219898@nixpkgs.nixlore.dev> <219898.rc1127265905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219898#discussion_r1127466911
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -1,42 +1,72 @@
> [...]
> +
> +    meta = meta // (with lib; {
> +      description = "Speech synthesizer based on the concatenation of diphones (binary only)";
> +    });
> +  };
> +
> +in
> +symlinkJoin {

Is that really a problem? There are a number of packages that use `symlinkJoin` the same way, e.g. `thunar-with-plugins`.
But `pname`/`version` is now passed.
Other options:
- Have the binary-derivation depend on voices (via let) and symlink while installing the binary, so override can be applied to the binary
- same as above, but make voices an argument of the binary derivation, so overrides can be applied to each
