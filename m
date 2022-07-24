From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sun, 24 Jul 2022 00:55:39 +0000
Message-ID: <179472.rc928180432@nixpkgs.nixlore.dev>
In-Reply-To: <179472.rc928155159@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.rc928155159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r928180432
X-GitHub-Login: jtojnar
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

Forgot about that too, maybe we should add a comment about that so that we do not try it again in the future. Something like “Cannot just add it to path in `preCheck` since that attribute will be passed to `mkDerivation` even with `doCheck = false`, causing a dependency cycle.”
