From: "bootstrap-prime" <bootstrap-prime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sun, 24 Jul 2022 00:46:31 +0000
Message-ID: <179472.rc928179893@nixpkgs.nixlore.dev>
In-Reply-To: <179472.rc928155159@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.rc928155159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r928179893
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

Wait, now I remember why we can't do that. String substitution like that is constructed whether or not checkPhase is actually used. that unconditional inclusion introduces a dependency cycle when trying to add pcsclite as a dependency of libfido2.

if we're talking about something like 
```
    export PATH="$PATH:${bluez.test}/test";
```
