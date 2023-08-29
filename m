From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parsec-bin: update runtime dependencies
Date: Tue, 29 Aug 2023 18:21:46 +0000
Message-ID: <248744.rc1309198789@nixpkgs.nixlore.dev>
In-Reply-To: <248744.patch.0ed4dff7dd5a@nixpkgs.nixlore.dev>
References: <248744@nixpkgs.nixlore.dev> <248744.patch.0ed4dff7dd5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248744#discussion_r1309198789
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
> @@ -74,6 +78,16 @@ stdenvNoCC.mkDerivation {
> [...]
> +
> +    autoPatchelf $out/bin
> +
> +    runHook postFixup
> +  '';
> +
> +  dontAutoPatchelf = true;
> +

Please add a comment why this is necessary. Commit messages are nice but it's better to have this sort of stuff in-code.
