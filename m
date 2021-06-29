From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault-bin: wrap with gawk glibc
Date: Tue, 29 Jun 2021 21:58:29 +0000
Message-ID: <128516.rc660992084@nixpkgs.nixlore.dev>
In-Reply-To: <128516.patch.2c402cc76066@nixpkgs.nixlore.dev>
References: <128516@nixpkgs.nixlore.dev> <128516.patch.2c402cc76066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128516#discussion_r660992084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
> @@ -41,6 +41,9 @@ in stdenv.mkDerivation {
>      mv vault $out/bin
>      echo "complete -C $out/bin/vault vault" > $out/share/bash-completion/completions/vault
>  
> +    wrapProgram $out/bin/vault \
> +      --set PATH ${lib.makeBinPath [ gawk glibc ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gawk glibc ]}
```
