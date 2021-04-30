From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-vault: add wrapper and simple install check
Date: Fri, 30 Apr 2021 10:10:24 +0000
Message-ID: <121155.rc623767072@nixpkgs.nixlore.dev>
In-Reply-To: <121155.rc623684112@nixpkgs.nixlore.dev>
References: <121155@nixpkgs.nixlore.dev> <121155.rc623684112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121155#discussion_r623767072
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-vault/default.nix b/pkgs/tools/admin/aws-vault/default.nix
> @@ -32,6 +39,12 @@ buildGoModule rec {
>      -X main.Version=v${version}
>    '';
>  
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/aws-vault --version 2>&1 | grep ${version} > /dev/null

Hmm, it doesn't actually test `xdg-utils`, just a simple sanity check to make sure that version is printed and binary is executable 🙂 . It's not necessary though.
The `xdg-utils` dependency is [implicit](https://github.com/99designs/aws-vault/blob/0c10c45693116608fb3765be304f554189f0df01/cli/login.go#L137). To properly test it we would need to have credentials 🤷🏻
