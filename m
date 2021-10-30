From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucg: rewrite tests
Date: Sat, 30 Oct 2021 15:41:17 +0000
Message-ID: <143708.rc739666901@nixpkgs.nixlore.dev>
In-Reply-To: <143708.rc739617115@nixpkgs.nixlore.dev>
References: <143708@nixpkgs.nixlore.dev> <143708.rc739617115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143708#discussion_r739666901
X-GitHub-Login: iAmMrinal0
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

according to the help section of `ucg`:
```
Exit status is 0 if any matches were found, 1 if no matches, 2 or greater on error.
```
so the following should suffice without the echo parts:
```
$out/bin/ucg pattern $testFile
```
EDIT: except the last two tests which you can see how you prefer to test it out.
