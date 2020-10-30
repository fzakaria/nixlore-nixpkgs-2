From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add step-ca 0.15.5
Date: Fri, 30 Oct 2020 15:02:25 +0000
Message-ID: <102131.rc515163829@nixpkgs.nixlore.dev>
In-Reply-To: <102131.patch.9e88b956bfbd@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev> <102131.patch.9e88b956bfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131#discussion_r515163829
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildGoModule, buildGoPackage, fetchFromGitHub }:
> +let
> +  sha256 = "01y4wi6j1frfpd6ndwrxw4sr9rwhj8m96mvp76rnszzwgvlydgd4";
> +  vendorSha256 = "1is4rvga3anmzqqd1bmdw3014lxrvnm19jrfpyvmdqh7pc7cm4i5";
> +  version = "0.15.5";
> +in

This `let in` isn't useful
You can do
```nix
buildGoModule rec {
```
and still use version in `src.rev` and `buildPhase` without the `let in`
