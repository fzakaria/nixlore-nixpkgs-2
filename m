From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Staging cleanup
Date: Thu, 16 Dec 2021 05:39:46 +0000
Message-ID: <145405.rc770238319@nixpkgs.nixlore.dev>
In-Reply-To: <145405.patch.77fd299feb01@nixpkgs.nixlore.dev>
References: <145405@nixpkgs.nixlore.dev> <145405.patch.77fd299feb01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145405#discussion_r770238319
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gss/default.nix b/pkgs/development/libraries/gss/default.nix
> @@ -1,21 +1,20 @@
> [...]
>      sha256 = "1syyvh3k659xf1hdv9pilnnhbbhs6vfapayp4xgdcc8mfgf9v4gz";
>    };
>  
>    buildInputs = lib.optional withShishi shishi;
>  
>    configureFlags = [
> -    "--${if withShishi != null then "enable" else "disable"}-kereberos5"
> +    "--${if withShishi then "enable" else "disable"}-kereberos5"

This is all kinds of weird. In addition to the null check you noticed, there is also a typo in `kerberos5`. Not sure how it ever worked.
