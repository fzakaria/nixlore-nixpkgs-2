From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 17 Apr 2021 19:39:34 +0000
Message-ID: <104457.rc615296314@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc613925643@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc613925643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r615296314
X-GitHub-Login: catern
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

Inline::C is cool and all, but...
Has anyone mentioned to upstream that the lack of support for ahead of time compilation/the dependency on a compiler at runtime, is fairly annoying for packaging? I'm sure other package managers would also prefer to not add a dependency on gcc to public-inbox, I don't think that's just us. (And the public-inbox maintainer is, I think, very responsive to such concerns)
