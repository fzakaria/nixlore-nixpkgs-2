From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xmlsec: fix build in darwin sandbox, make tests (more) reproducible
Date: Thu, 26 Nov 2020 09:31:55 +0000
Message-ID: <102188.rc530889631@nixpkgs.nixlore.dev>
In-Reply-To: <102188@nixpkgs.nixlore.dev>
References: <102188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102188#discussion_r530889631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xmlsec/default.nix b/pkgs/development/libraries/xmlsec/default.nix
> @@ -32,6 +32,11 @@ stdenv.mkDerivation {
>    enableParallelBuilding = true;
>    doCheck = true;
>    checkInputs = [ nss_3_53.tools ];
> +  preCheck = ''
> +  substituteInPlace tests/testrun.sh \
> +    --replace 'timestamp=`date +%Y%m%d_%H%M%S`' 'timestamp=19700101_000000' \
> +    --replace 'TMPFOLDER=/tmp' '$(mktemp -d)'

```suggestion
    substituteInPlace tests/testrun.sh \
      --replace 'timestamp=`date +%Y%m%d_%H%M%S`' 'timestamp=19700101_000000' \
      --replace 'TMPFOLDER=/tmp' '$(mktemp -d)'
```
