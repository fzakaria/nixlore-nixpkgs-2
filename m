From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwalletcli: fix kwalletcli_getpin command
Date: Mon, 29 Aug 2022 20:22:09 +0000
Message-ID: <188818.rc957762424@nixpkgs.nixlore.dev>
In-Reply-To: <188818.patch.a8fa628a882d@nixpkgs.nixlore.dev>
References: <188818@nixpkgs.nixlore.dev> <188818.patch.a8fa628a882d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188818#discussion_r957762424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kwalletcli/default.nix b/pkgs/tools/security/kwalletcli/default.nix
> @@ -38,6 +41,9 @@ mkDerivation rec {
>      wrapProgram $out/bin/pinentry-kwallet \
>        --prefix PATH : $out/bin:${lib.makeBinPath [ pinentry-qt ]} \
>        --set-default PINENTRY pinentry-qt
> +    wrapProgram $out/bin/kwalletcli_getpin \
> +      --prefix PATH : $out/bin:${lib.makeBinPath [ pinentry-qt ]} \
> +      --set-default PINENTRY pinentry-qt

```suggestion
    for program in pinentry-kwallet kwalletcli_getpin; do
      wrapProgram $out/bin/$program \
        --prefix PATH : $out/bin:${lib.makeBinPath [ pinentry-qt ]} \
        --set-default PINENTRY pinentry-qt
    done
```
