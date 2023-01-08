From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Sun, 08 Jan 2023 18:48:54 +0000
Message-ID: <209620.rc1064186492@nixpkgs.nixlore.dev>
In-Reply-To: <209620.patch.3cff1da83480@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.patch.3cff1da83480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064186492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -36,17 +27,51 @@ stdenv.mkDerivation rec {
> [...]
> +  buildPhase = ''
> +    substituteInPlace AAXtoMP3 \
> +      --replace 'GREP="grep"'                   'GREP="${gnugrep}/bin/grep"' \
> +      --replace 'GREP="ggrep"'                  'GREP="${gnugrep}/bin/grep"' \
> +      --replace 'FIND="find"'                   'FIND="${findutils}/bin/find"' \
> +      --replace 'FIND="gfind"'                  'FIND="${findutils}/bin/find"' \
> +      --replace 'SED="sed"'                     'SED="${gnused}/bin/sed"' \
> +      --replace 'SED="gsed"'                    'SED="${gnused}/bin/sed"' \

```suggestion
      --replace 'GREP="grep"' 'GREP="${gnugrep}/bin/grep"' \
      --replace 'GREP="ggrep"' 'GREP="${gnugrep}/bin/grep"' \
      --replace 'FIND="find"'  'FIND="${findutils}/bin/find"' \
      --replace 'FIND="gfind"' 'FIND="${findutils}/bin/find"' \
      --replace 'SED="sed"' 'SED="${gnused}/bin/sed"' \
      --replace 'SED="gsed"' 'SED="${gnused}/bin/sed"' \
```
