From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciiquarium-transparent: init at unstable-2023-02-19
Date: Tue, 05 Sep 2023 18:30:02 +0000
Message-ID: <253439.rc1316254535@nixpkgs.nixlore.dev>
In-Reply-To: <253439.rc1316249319@nixpkgs.nixlore.dev>
References: <253439@nixpkgs.nixlore.dev> <253439.rc1316249319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253439#discussion_r1316254535
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciiquarium-transparent/package.nix b/pkgs/by-name/as/asciiquarium-transparent/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [perlPackages.perl];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp asciiquarium $out/bin/asciiquarium
> +    wrapProgram $out/bin/asciiquarium --set PERL5LIB ${perlPackages.makeFullPerlPath [perlPackages.TermAnimation]}
> +  '';
> +  meta = with lib; {
> +    description = mdDoc ''

What you say is true for descriptions in modules, but `meta.description` in packages is in plain text, as far as I know. An example can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#meta-attributes-chap-meta).
