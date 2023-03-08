From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: add package test
Date: Wed, 08 Mar 2023 11:16:20 +0000
Message-ID: <217547.rc1129277717@nixpkgs.nixlore.dev>
In-Reply-To: <217547.patch.9670b19ce8f7@nixpkgs.nixlore.dev>
References: <217547@nixpkgs.nixlore.dev> <217547.patch.9670b19ce8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217547#discussion_r1129277717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-mockery/default.nix b/pkgs/development/tools/go-mockery/default.nix
> @@ -24,6 +24,36 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-Dl8Q6fQa7BKp06a4OT82+wHYQRN1aWZ2qK25GzhOw8A=";
>  
> +  passthru.tests = {
> +    generateMock = runCommand "${pname}-test" {
> +      buildInputs = [ go ];
> +    } ''
> +      if [[ `${go-mockery}/bin/mockery --version` != *"${version}"* ]]; then

```suggestion
      if [[ $(mockery --version) != *"${version}"* ]]; then
```
