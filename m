From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix cross-compilation, enable strictDeps
Date: Sat, 18 Sep 2021 10:03:34 +0000
Message-ID: <138303.rc711568739@nixpkgs.nixlore.dev>
In-Reply-To: <138303.patch.68b5339f0996@nixpkgs.nixlore.dev>
References: <138303@nixpkgs.nixlore.dev> <138303.patch.68b5339f0996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138303#discussion_r711568739
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -50,7 +54,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> -    "--enable-unit"
> +    (lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) "--enable-unit")
>      "--enable-integration"

What does `--enable-integration` do? Assuming it runs integration tests, should they be run when cross-compiling?

I had this as a quickfix when I needed to build a pkgsStatic.tpm2-tss:
```
    tpm2-tss = prev.tpm2-tss.overrideAttrs (old: {
      configureFlags = [];
    });
