From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: init at 1.01
Date: Wed, 05 Aug 2020 22:08:29 +0000
Message-ID: <93676.rc466031892@nixpkgs.nixlore.dev>
In-Reply-To: <93676.patch.ab602aa6e43d@nixpkgs.nixlore.dev>
References: <93676@nixpkgs.nixlore.dev> <93676.patch.ab602aa6e43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93676#discussion_r466031892
X-GitHub-Login: AndersonTorres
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

Is this some custom license?  Maybe it could be added to the licenses list.

As far as I have seen by googling, it looks like a customized ISC license. Anyway, update the `meta.licenses` attribute.

https://git.fifth.space/sacc/file/LICENSE.html
