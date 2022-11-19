From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pyspnego: 0.5.3 -> 0.6.3
Date: Sat, 19 Nov 2022 15:23:27 +0000
Message-ID: <201887.rc1027105284@nixpkgs.nixlore.dev>
In-Reply-To: <201887.patch.5ddc1de892d8@nixpkgs.nixlore.dev>
References: <201887@nixpkgs.nixlore.dev> <201887.patch.5ddc1de892d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201887#discussion_r1027105284
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
> @@ -9,28 +9,41 @@
> [...]
> -    krb5
> -    ruamel-yaml
>    ];
>  
> +  passthru.optional-dependencies = {
> +    kerberos = [
> +      gssapi
> +      krb5

That is not a python package. See https://github.com/NixOS/nixpkgs/pull/186903.
