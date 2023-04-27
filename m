From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Thu, 27 Apr 2023 01:11:09 +0000
Message-ID: <227803.rc1178530176@nixpkgs.nixlore.dev>
In-Reply-To: <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1178530176
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -195,7 +209,6 @@ in (buildEnv {
>        rm "$link"
>        makeWrapper "$target" "$link" \
>          --prefix PATH : "${gnused}/bin:${gnugrep}/bin:${coreutils}/bin:$out/bin:${perl}/bin" \
> -        --prefix PERL5LIB : "$PERL5LIB" \

while playing around with this, I stumbled upon the following behaviour:
```
✗ nix-build -A texlive.combined.scheme-full
/nix/store/swgky9ggf2i46sa4kvxvlxqdnq8p3x4h-texlive-combined-full-2022.20221227

ulli on pumpkin nixpkgs (954019f) [$?] 
➜ ./result/bin/fmtutil                     
Can't locate TeXLive/TLUtils.pm in @INC (you may need to install the TeXLive::TLUtils module) (@INC contains: /nix/store/6ljka8irx9j91h4xpy08qz24gkmmkq4w-texlive-combined-2022-texmfroot/tlpkg /nix/store/6ljka8irx9j91h4xpy08qz24gkmmkq4w-texlive-combined-2022-texmfroot/texmf-dist/scripts/texlive /nix/store/m6kc0wg6zii4bcw0fqxmclgy27ph09va-perl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi /nix/store/m6kc0wg6zii4bcw0fqxmclgy27ph09va-perl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/m6kc0wg6zii4bcw0fqxmclgy27ph09va-perl-5.36.0/lib/perl5/5.36.0/x86_64-linux-thread-multi /nix/store/m6kc0wg6zii4bcw0fqxmclgy27ph09va-perl-5.36.0/lib/perl5/5.36.0) at ./result/bin/fmtutil line 45.
BEGIN failed--compilation aborted at ./result/bin/fmtutil line 45.
```

What happens here is that `fmtutil` populates `@INC` by running `kpsewhich` from PATH. In this case this is the wrong system kpsewhich, which returns the wrong TEXMFROOT which doesn't include `/tlpkg` yet.
Is it reasonable for software to assume that it's (first) in PATH? Should we support the case where it isn't? (i.e. by prepending $out/bin to $PATH when wrapping (everything) or patching the invocations to use absolute paths)
