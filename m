From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Wed, 17 Feb 2021 14:39:30 +0000
Message-ID: <106063.rc577664364@nixpkgs.nixlore.dev>
In-Reply-To: <106063.r592262694@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.r592262694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r577664364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/openethereum/default.nix b/pkgs/applications/blockchains/openethereum/default.nix
> @@ -38,7 +38,12 @@ rustPlatform.buildRustPackage rec {
>    cargoBuildFlags = [ "--features final" ];
>  
>    # test result: FAILED. 88 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
> -  doCheck = false;
> +  #doCheck = false;
> +  # Fix tests by preventing them from writing to /homeless-shelter.
> +  preCheck = "export HOME=$(mktemp -d)";

```suggestion
  preCheck = ''
    export HOME=$(mktemp -d)
  '';
```
