From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 12:50:37 +0000
Message-ID: <216245.rc2686284475@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681281636@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681281636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686284475
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    ${concatStrings (
> +      mapAttrsToList (n: v: ''
> +        bzip2 -dc ${v} > $out/share/dlib-data/${n}
> +      '') data
> +    )}
> +
> +    mkdir -p $out/share/applications
> +    cp "${desktopItem}"/share/applications/* "$out/share/applications/"

Cool, didn't know about it. Fixed.
