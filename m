From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maxima: 5.42.2 -> 5.44.0
Date: Fri, 06 Nov 2020 20:44:48 +0000
Message-ID: <102861.rc518995887@nixpkgs.nixlore.dev>
In-Reply-To: <102861.patch.34e630550b49@nixpkgs.nixlore.dev>
References: <102861@nixpkgs.nixlore.dev> <102861.patch.34e630550b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102861#discussion_r518995887
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -16,14 +16,20 @@ stdenv.mkDerivation ({
> [...]
> +
>    buildInputs = stdenv.lib.filter (x: x != null) [
>      sbcl ecl texinfo perl python makeWrapper
>      gnuplot   # required in the test suite
>    ];
>  
> +  postPatch = ''
> +    sed -e 's|/usr/bin/env perl|${perl}/bin/perl|' -i doc/info/Makefile.am

```suggestion
    substituteInPlace doc/info/Makefile.am --replace "/usr/bin/env perl" "${perl}/bin/perl"
```
The advantage is that it will print a warning if the replacement pattern is not found.
