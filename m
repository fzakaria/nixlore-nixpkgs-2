From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neothesia: init at unstable-2024-07-21
Date: Tue, 14 Nov 2023 16:09:04 +0000
Message-ID: <256882.rc1392854513@nixpkgs.nixlore.dev>
In-Reply-To: <256882.patch.a01c4dabc9ef@nixpkgs.nixlore.dev>
References: <256882@nixpkgs.nixlore.dev> <256882.patch.a01c4dabc9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256882#discussion_r1392854513
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/neothesia/default.nix b/pkgs/applications/audio/neothesia/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  ] ++ (if cli then [
> +    ffmpeg-full
> +  ] else [
> +    #fontconfig
> +  ]);
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

```suggestion
    lockFile = ./Cargo.lock;
```
This is IFD here (<https://nixos.org/manual/nix/unstable/language/import-from-derivation>) and that is currently disallowed in nixpkgs

You'll need to copy the Cargo.lock file into nixpkgs unfortunately and reference it

(also the `out` dir in the root still needs to be removed: <https://github.com/NixOS/nixpkgs/pull/256882/files#diff-ebf70d31835017636a8cab71dd0e0d2f3b397b9a331a98eabf030ccd60f8c0ba>)
