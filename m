From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: specify license
Date: Mon, 22 Feb 2021 16:57:36 +0000
Message-ID: <113992.rc580414721@nixpkgs.nixlore.dev>
In-Reply-To: <113992.patch.8153aa3c1168@nixpkgs.nixlore.dev>
References: <113992@nixpkgs.nixlore.dev> <113992.patch.8153aa3c1168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113992#discussion_r580414721
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/calc/default.nix b/pkgs/applications/science/math/calc/default.nix
> @@ -41,7 +41,9 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "C-style arbitrary precision calculator";
>      homepage = "http://www.isthe.com/chongo/tech/comp/calc/";
> -    license = licenses.lgpl21Only;
> +    # The licensing situation depends on readline (see section 3 of the LGPL)
> +    # If linked against readline then GPLv2 otherwise LGPLv2.1
> +    license = with licenses; [ gpl2Only lgpl21Only ];

```suggestion
    license = with licenses; if enableReadline then gpl2Only else lgpl21Only;
```
