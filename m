From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpwquality: 1.4.2 -> 1.4.4
Date: Wed, 23 Mar 2022 09:55:43 +0000
Message-ID: <161652.rc833065678@nixpkgs.nixlore.dev>
In-Reply-To: <161652.rc832805000@nixpkgs.nixlore.dev>
References: <161652@nixpkgs.nixlore.dev> <161652.rc832805000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161652#discussion_r833065678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4665,6 +4665,13 @@ in {
>  
>    libpyvivotek = callPackage ../development/python-modules/libpyvivotek { };
>  
> +  libpwquality = pipe pkgs.libpwquality [
> +    toPythonModule
> +    (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
> +    (p: p.override { enablePython = true; inherit python; })
> +    (p: p.py)

Hmmm... I think it would be easier to understand if we just passed in enablePython and then set meta inside the package with lib.optional.
