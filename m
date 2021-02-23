From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tpm2-pytss: init at 0.2.4
Date: Tue, 23 Feb 2021 08:12:14 +0000
Message-ID: <114080.rc580836157@nixpkgs.nixlore.dev>
In-Reply-To: <114080.patch.eea5575bd364@nixpkgs.nixlore.dev>
References: <114080@nixpkgs.nixlore.dev> <114080.patch.eea5575bd364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114080#discussion_r580836157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -27,14 +27,40 @@ stdenv.mkDerivation rec {
> [...]
> -  postPatch = "patchShebangs script";
> +  patches = [
> +    # Do not rely on dynamic loader path
> +    # TCTI loader relies on dlopen(), this patch prefixes all calls with the output directory
> +    ./no-dynamic-loader-path.patch
> +  ];
> +  postPatch = ''
> +    patchShebangs script

```suggestion
  ];

  postPatch = ''
    patchShebangs script
```
