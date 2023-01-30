From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Mon, 30 Jan 2023 10:26:03 +0000
Message-ID: <207115.rc1090433794@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1090433794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20325,7 +20338,7 @@ with pkgs;
>    krb5 = callPackage ../development/libraries/kerberos/krb5.nix {
>      inherit (buildPackages.darwin) bootstrap_cmds;
>    };
> -  libkrb5 = krb5.override { type = "lib"; };
> +  libkrb5 = krb5.override { type = "lib"; withVerto = false; };

```suggestion
  libkrb5 = krb5.override { type = "lib"; };
```
thats the default, so we don't need to repeat it here
