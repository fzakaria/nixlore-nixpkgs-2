From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: include cvsps in git-cvsimport PATH
Date: Mon, 21 Jun 2021 09:03:38 +0000
Message-ID: <112888.rc655201697@nixpkgs.nixlore.dev>
In-Reply-To: <112888.patch.b57c264738ef@nixpkgs.nixlore.dev>
References: <112888@nixpkgs.nixlore.dev> <112888.patch.b57c264738ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112888#discussion_r655201697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -191,6 +191,7 @@ stdenv.mkDerivation {
>        makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/bin/git-credential-netrc \
>                    --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
>        wrapProgram $out/libexec/git-core/git-cvsimport \
> +                  --prefix PATH : ${cvsps}/bin/cvsps \

```suggestion
                  --prefix PATH : ${lib.makeBinPath [ cvsps ]} \
```
