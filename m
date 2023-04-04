From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 13:33:46 +0000
Message-ID: <224366.rc1157265902@nixpkgs.nixlore.dev>
In-Reply-To: <224366.patch.7fa321470335@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.patch.7fa321470335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1157265902
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,67 +1,59 @@
> [...]
> +      cp -r "$src/." "$out"
> +      chmod +w "$out"
> +      cp -r "${ankiSrc}" "$out/anki"
> +      chmod -R +w "$out/anki"
> +      patch -d "$out/anki" -Np1 < "$src/anki_patch/d9d36078f17a2b4b8b44fcb802eb274911ebabe7_anki_rslib.patch"
> +    '';
> +  };
> +in rustPlatform.buildRustPackage rec {

The `rec` there isn't needed (thanks [nil](https://github.com/oxalica/nil))
