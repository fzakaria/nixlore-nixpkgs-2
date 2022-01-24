From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Mon, 24 Jan 2022 19:48:30 +0000
Message-ID: <156565.rc791098884@nixpkgs.nixlore.dev>
In-Reply-To: <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.patch.b10399bf398a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r791098884
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +  '';
> +
> +  postFixup = lib.optionalString enableQt ''
> +    wrapQtApp $out/bin/electrum-grs
> +  '';
> +
> +  postCheck = ''
> +    $out/bin/electrum-grs help >/dev/null

Can you use [`testVersion`](https://github.com/NixOS/nixpkgs/blob/1b1fe46bb1f2d86cd47353c8d921f6c09677b294/pkgs/build-support/trivial-builders.nix#L785) instead? It does essentially the same thing, but it also checks if the output contains the version.

Not actually sure if this program displays that on it's help page though.
