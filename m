From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truvari: 2.1.1 -> 4.0.0
Date: Thu, 13 Apr 2023 05:09:16 +0000
Message-ID: <225098.rc1165005415@nixpkgs.nixlore.dev>
In-Reply-To: <225098.patch.bcde2c154f46@nixpkgs.nixlore.dev>
References: <225098@nixpkgs.nixlore.dev> <225098.patch.bcde2c154f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225098#discussion_r1165005415
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -1,42 +1,69 @@
> [...]
> +
>    pythonImportsCheck = [ "truvari" ];
>  
> +  nativeCheckInputs = [
> +    htslib
> +  ] ++ (with python3Packages; [
> +    coverage
> +  ]);

```suggestion
  nativeCheckInputs = [
    htslib
    bcftools
  ] ++ (with python3Packages; [
    anybadge
    coverage
  ]);
```
