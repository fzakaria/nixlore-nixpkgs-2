From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garble: Update to v0.5.1 and go1.17
Date: Sat, 29 Jan 2022 07:05:50 +0000
Message-ID: <157228.rc795013277@nixpkgs.nixlore.dev>
In-Reply-To: <157228.patch.a274ccc54905@nixpkgs.nixlore.dev>
References: <157228@nixpkgs.nixlore.dev> <157228.patch.a274ccc54905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157228#discussion_r795013277
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/garble.nix b/pkgs/build-support/go/garble.nix
> @@ -2,25 +2,25 @@
> [...]
>  
> -  preBuild = ''
> -    # https://github.com/burrowers/garble/issues/184
> -    substituteInPlace testdata/scripts/tiny.txt \
> -      --replace "{6,8}" "{4,8}"
> -  '' + lib.optionalString (!stdenv.isx86_64) ''
> +  # Used for some of the tests.
> +  nativeBuildInputs = [git];

```suggestion
  checkInputs = [git];
```
