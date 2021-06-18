From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: Fix netdata-claim.sh
Date: Fri, 18 Jun 2021 18:07:58 +0000
Message-ID: <127381.rc654603695@nixpkgs.nixlore.dev>
In-Reply-To: <127381.patch.24d5b0504616@nixpkgs.nixlore.dev>
References: <127381@nixpkgs.nixlore.dev> <127381.patch.24d5b0504616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127381#discussion_r654603695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -79,7 +79,7 @@ in stdenv.mkDerivation rec {
>    ];
>  
>    postFixup = ''
> -    rm -r $out/sbin
> +    wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${openssl}/bin

```suggestion
    wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${lib.makeBinPath [ openssl ]}
```
