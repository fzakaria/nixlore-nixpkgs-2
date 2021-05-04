From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Tue, 04 May 2021 20:23:17 +0000
Message-ID: <120874.rc626079827@nixpkgs.nixlore.dev>
In-Reply-To: <120874.patch.8fa0db7b69f6@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev> <120874.patch.8fa0db7b69f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#discussion_r626079827
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
> @@ -3,25 +3,42 @@
> [...]
> +    pname = lib.replaceStrings ["-"] ["_"] pname;
>      sha256 = "409a6621c383641456c074f0f0350a24a4a58e910eaeef14e9bbce3e00ad6690";
>    };
>  
> -  propagatedBuildInputs = [ numpy astropy astropy-helpers ];
> +  nativeBuildInputs = [
> +    astropy-extension-helpers
> +    setuptools_scm

```suggestion
    setuptools-scm
```
