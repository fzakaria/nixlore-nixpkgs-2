From: "bootstrap-prime" <bootstrap-prime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sun, 03 Jul 2022 22:27:41 +0000
Message-ID: <179472.rc912544185@nixpkgs.nixlore.dev>
In-Reply-To: <179472.rc912364689@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.rc912364689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r912544185
X-GitHub-Login: bootstrap-prime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
> @@ -53,11 +54,13 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      runHook preCheck
> -    export PATH="$PATH:${lib.getOutput "test" bluez}/test";
> +    ${if doCheck then ''export PATH="$PATH:${lib.getOutput "test" bluez}/test'' else ""}";

ofborg is unhappy with this, should I use the original test attribute acquisition method? 
`lib.getOutput "test" bluez`
