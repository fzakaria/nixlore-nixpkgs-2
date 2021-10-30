From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucg: rewrite tests
Date: Sat, 30 Oct 2021 06:39:21 +0000
Message-ID: <143708.rc739617115@nixpkgs.nixlore.dev>
In-Reply-To: <143708.patch.dc4e3b543dd2@nixpkgs.nixlore.dev>
References: <143708@nixpkgs.nixlore.dev> <143708.patch.dc4e3b543dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143708#discussion_r739617115
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ucg/default.nix b/pkgs/tools/text/ucg/default.nix
> @@ -22,6 +19,20 @@ in stdenv.mkDerivation {
> [...]
>    buildInputs = [ pcre ];
>  
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    testFile=$(mktemp /tmp/ucg-test.XXXX)
> +    echo -ne 'Lorem ipsum dolor sit amet\n2.7182818284590' > $testFile
> +    $out/bin/ucg 'dolor' $testFile && echo OK || echo fail

If any of these commands return nonzero, they will take the `||` path and return the result of the `echo fail` (success) and proceed happily. So we need to either remove the `&&`/`||`, or add another mechanism to make the exit code nonzero.
