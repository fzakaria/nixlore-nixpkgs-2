From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: fix cross-compilation
Date: Sun, 22 May 2022 22:29:20 +0000
Message-ID: <174049.rc878934616@nixpkgs.nixlore.dev>
In-Reply-To: <174049.patch.be2ceef4f126@nixpkgs.nixlore.dev>
References: <174049@nixpkgs.nixlore.dev> <174049.patch.be2ceef4f126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174049#discussion_r878934616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -61,7 +61,8 @@ stdenv.mkDerivation rec {
>  
>    makeFlags= [
>      "CC=${stdenv.cc.targetPrefix}cc"
> -    "STRIP="  # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
> +    "STRIP="       # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
> +    "STRIP_OPTS="  # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.

```suggestion
    # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
    "STRIP="       
    "STRIP_OPTS="
```

Commenting it once is probably sufficient.
