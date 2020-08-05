From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: init at 1.01
Date: Wed, 05 Aug 2020 22:18:02 +0000
Message-ID: <93676.rc466035362@nixpkgs.nixlore.dev>
In-Reply-To: <93676.rc466031892@nixpkgs.nixlore.dev>
References: <93676@nixpkgs.nixlore.dev> <93676.rc466031892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93676#discussion_r466035362
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/sacc/default.nix b/pkgs/applications/networking/gopher/sacc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace config.mk \
> +      --replace curses ncurses \
> +      --replace "/usr/local" "$out"
> +    '';
> +
> +  postInstall = ''
> +    install -Dm644 LICENSE $out/share/sacc/LICENSE

Kinda zoned out while packaging this, yeah installing the license is kind of unnecessary.

It is in fact the ISC license except they use "and" instead of "and/or" in one instance which is probably insignificant.
