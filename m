From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: split derivation for bin and data files
Date: Tue, 07 Mar 2023 02:07:44 +0000
Message-ID: <219898.rc1127265905@nixpkgs.nixlore.dev>
In-Reply-To: <219898.patch.c4e4e5294bce@nixpkgs.nixlore.dev>
References: <219898@nixpkgs.nixlore.dev> <219898.patch.c4e4e5294bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219898#discussion_r1127265905
X-GitHub-Login: SuperSandro2000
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

The only problem is, that mbrola is now not exposing pname and version and probably some other mkDerivation specific things.
