From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Fri, 16 Apr 2021 10:34:48 +0000
Message-ID: <104457.rc614737983@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc613925643@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc613925643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r614737983
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -59,7 +70,12 @@ buildPerlPackage rec {
> [...]
>    postInstall = ''
>      for prog in $out/bin/*; do
> -        wrapProgram $prog --prefix PATH : ${lib.makeBinPath [ git ]}
> +        wrapProgram $prog --prefix PATH : ${lib.makeBinPath [
> +          git
> +          /* for InlineC */
> +          gnumake
> +          stdenv.cc

Ah, I see -- Inline::C is different to XS, in that the code is generated at runtime.  So we can't compile at ahead of time and will need a C compiler.  In that case, the usual approach I've seen here (that is cross-friendly) is to wrap with `gcc` instead of `stdenv.cc.`
