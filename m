From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Mon, 30 Jan 2023 20:12:12 +0000
Message-ID: <213256.rc1091093673@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1091093673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -256,7 +257,13 @@ in rec {
> [...]
> -      mkdir -p $out/share/man
> +      mkdir -p $out/share/man/man8
> +      (
> +        cd ${mdocSource}
> +        for mp in man-*.8; do
> +          cp "$mp" "$out/share/man/man8/''${mp#man-}"
> +        done
> +      )

If the man pages are already named correct, we can just use installManPage.
