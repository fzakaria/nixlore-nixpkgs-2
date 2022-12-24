From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Sat, 24 Dec 2022 01:38:17 +0000
Message-ID: <206742.rc1056711976@nixpkgs.nixlore.dev>
In-Reply-To: <206742.patch.f39abbc35004@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.patch.f39abbc35004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1056711976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -200,6 +202,12 @@ then abort ("mkDerivation was called with unsupported hardening flags: " + lib.g
>  else let
>    doCheck = doCheck';
>    doInstallCheck = doInstallCheck';
> +  buildInputs' = buildInputs ++ (lib.optionals doCheck checkInputs) ++ (lib.optionals doInstallCheck installCheckInputs);

```suggestion
  buildInputs' = buildInputs
    ++ lib.optionals doCheck checkInputs
    ++ lib.optionals doInstallCheck installCheckInputs;
```
