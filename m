From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: init at 1.01
Date: Wed, 05 Aug 2020 22:19:24 +0000
Message-ID: <93676.rc466035828@nixpkgs.nixlore.dev>
In-Reply-To: <93676.rc466031892@nixpkgs.nixlore.dev>
References: <93676@nixpkgs.nixlore.dev> <93676.rc466031892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93676#discussion_r466035828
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

Fixed.
