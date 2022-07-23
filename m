From: "bootstrap-prime" <bootstrap-prime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sat, 23 Jul 2022 23:32:18 +0000
Message-ID: <179472.rc928175349@nixpkgs.nixlore.dev>
In-Reply-To: <179472.rc928155159@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.rc928155159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r928175349
X-GitHub-Login: bootstrap-prime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
> @@ -8,9 +8,15 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  pbap-client = runCommand "pbap-client" { } ''
> +    mkdir -p "$out/bin"
> +    ln -s "${bluez.test}/test/pbap-client" "$out/bin/pbap-client"
> +  '';

Sure, I can do that
