From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 08 Mar 2023 12:44:14 +0000
Message-ID: <207115.rc1129374542@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1090434367@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1090434367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1129374542
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +    substitute ${pathsPy} ipaplatform/nixos/paths.py \
> +      --subst-var out \
> +      --subst-var-by bind ${bind.dnsutils} \
> +      --subst-var-by curl ${curl} \
> +      --subst-var-by kerberos ${kerberos}
> +  '';
> +
> +  PYTHON = "${python3}/bin/python";

I removed it entirely. It doesn't appear to be neccessary.
