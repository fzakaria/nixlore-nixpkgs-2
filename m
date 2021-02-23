From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tpm2-pytss: init at 0.2.4
Date: Tue, 23 Feb 2021 08:14:18 +0000
Message-ID: <114080.rc580837286@nixpkgs.nixlore.dev>
In-Reply-To: <114080.patch.eea5575bd364@nixpkgs.nixlore.dev>
References: <114080@nixpkgs.nixlore.dev> <114080.patch.eea5575bd364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114080#discussion_r580837286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -27,14 +27,40 @@ stdenv.mkDerivation rec {
> [...]
>  
>    doCheck = true;
> +  preCheck = ''
> +    # Since we rewrote the load path in the dynamic loader for the TCTI
> +    # The various tcti implementation should be placed in their target directory
> +    # before we could run tests
> +    installPhase
> +    dontInstall=1 # install already done, dont need another one

```suggestion
    # install already done, dont need another one
    export dontInstall=1
```
