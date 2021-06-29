From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault-bin: wrap with gawk glibc
Date: Tue, 29 Jun 2021 21:58:18 +0000
Message-ID: <128516.rc660992008@nixpkgs.nixlore.dev>
In-Reply-To: <128516.patch.8161c0930504@nixpkgs.nixlore.dev>
References: <128516@nixpkgs.nixlore.dev> <128516.patch.8161c0930504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128516#discussion_r660992008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
> @@ -15,13 +19,16 @@ buildGoPackage rec {
> [...]
>    buildFlagsArray = [ "-tags=vault" "-ldflags=-s -w -X ${goPackagePath}/sdk/version.GitCommit=${src.rev}" ];
>  
>    postInstall = ''
>      echo "complete -C $out/bin/vault vault" > vault.bash
>      installShellCompletion vault.bash
> +
> +    wrapProgram $out/bin/vault \
> +      --set PATH ${lib.makeBinPath [ gawk glibc ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gawk glibc ]}
```
