From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdx-license-list-data: make all formats available
Date: Sat, 26 Feb 2022 13:52:10 +0000
Message-ID: <161958.rc815313211@nixpkgs.nixlore.dev>
In-Reply-To: <161958.patch.88198555d040@nixpkgs.nixlore.dev>
References: <161958@nixpkgs.nixlore.dev> <161958.patch.88198555d040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161958#discussion_r815313211
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/spdx-license-list-data/default.nix b/pkgs/data/misc/spdx-license-list-data/default.nix
> @@ -2,28 +2,45 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
> -    install -vDt $out/json json/licenses.json
> +    mkdir -pv $out
> +    for t in $_types
> +    do
> +      _outpath=$(eval echo "\$$t")

```suggestion
      _outpath=''${!t}
```
