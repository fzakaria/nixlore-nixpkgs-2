From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 12:51:18 +0000
Message-ID: <108562.rc552578396@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.bc8d72e32f70@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.bc8d72e32f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552578396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/ltfat/default.nix b/pkgs/development/octave-modules/ltfat/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    jre
> +  ];
> +
> +  meta = {
> +    name = "The Large Time-Frequency Analysis Toolbox";
> +    homepage = "https://octave.sourceforge.io/${pname}/index.html";
> +    license = stdenv.lib.licenses.gpl3Plus;
> +    maintainers = with stdenv.pkgs.maintainers; [ KarlJoad ];

```suggestion
  meta = with stdenv.lib; {
    name = "The Large Time-Frequency Analysis Toolbox";
    homepage = "https://octave.sourceforge.io/${pname}/index.html";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ KarlJoad ];
```
