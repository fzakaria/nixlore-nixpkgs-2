From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make namazu package build
Date: Sat, 17 Jul 2021 18:44:27 +0000
Message-ID: <129400.rc671730400@nixpkgs.nixlore.dev>
In-Reply-To: <129400.patch.7100800ca6e8@nixpkgs.nixlore.dev>
References: <129400@nixpkgs.nixlore.dev> <129400.patch.7100800ca6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129400#discussion_r671730400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/namazu/default.nix b/pkgs/tools/text/namazu/default.nix
> @@ -1,30 +1,21 @@
> [...]
> -    ( cd File-MMagic &&                              \
> -      perl Makefile.PL                               \
> -        LIB="$out/${perl.libPrefix}/${perl.version}" \
> -        INSTALLSITEMAN3DIR="$out/man" &&             \
> -      make && make install )
> -    export PERL5LIB="$out/${perl.libPrefix}/${perl.version}:$PERL5LIB"
> +  postInstall = ''
> +      wrapProgram $out/bin/mknmz --set PERL5LIB ${perlPackages.makeFullPerlPath [ perlPackages.FileMMagic ]}

```suggestion
    wrapProgram $out/bin/mknmz --set PERL5LIB ${perlPackages.makeFullPerlPath [ perlPackages.FileMMagic ]}
```
