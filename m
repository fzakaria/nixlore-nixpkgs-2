From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Wed, 11 May 2022 23:53:29 +0000
Message-ID: <104457.rc870837878@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc870468226@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc870468226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r870837878
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -22,53 +77,86 @@ in
> [...]
>    postInstall = ''
>      for prog in $out/bin/*; do
> -        wrapProgram $prog --prefix PATH : ${lib.makeBinPath [ git ]}
> +        wrapProgram $prog --prefix PATH : ${lib.makeBinPath [
> +          git
> +          /* for InlineC */
> +          gnumake
> +          gcc

Hmm, [looks like](https://metacpan.org/pod/Inline::C) `InlineC` is not bound to any specific C compiler or `make` utility, so I'm not sure if that would be better. Likely a question to be addressed by maintainers of the Perl infrastructure. In the meantime the few other uses of `InlineC` in Nixpkgs seem to rely on the user to install those utilities system wide (eg. in `environment.systemPackages`).

`public-inbox` is run both as `systemd` services and on the command line (for administrative tasks), in both cases `git` must be available for sure, and I guess `InlineC` (and hence `gcc` and `gnumake`) are only used by the services, but I don't know `public-inbox`'s internals enough to be sure, and that can change in the future, that's why I'm adding them all in scope with that wrapper.
