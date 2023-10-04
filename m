From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Wed, 04 Oct 2023 06:46:53 +0000
Message-ID: <258341.rc1345278523@nixpkgs.nixlore.dev>
In-Reply-To: <258341.rc1345261653@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev> <258341.rc1345261653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#discussion_r1345278523
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp -R "usr/share" "$out/share"
> +    chmod -R g-w "$out"
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    wrapGApp "$out/opt/Bruno/bruno"
> +    ln -s "$out/opt/Bruno/bruno" "$out/bin/bruno"

That does make more sense, for some reason I thought it would not follow the symlink. Fixed.
