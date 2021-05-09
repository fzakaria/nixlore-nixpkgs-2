From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Sun, 09 May 2021 00:20:46 +0000
Message-ID: <121758.rc628812489@nixpkgs.nixlore.dev>
In-Reply-To: <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev> <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#discussion_r628812489
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
> @@ -63,6 +64,11 @@ buildGoPackage rec {
> [...]
>  
> +    if [ ! -z "${toString overrideEtc}" ]; then
> +      substituteInPlace agent/appconfig/constants_unix.go \
> +        --replace '"/etc/amazon/ssm/"' '"${placeholder "out"}/etc/amazon/ssm/"'
> +    fi
> +
>      echo "${version}" > VERSION
>    '';

```suggestion
    echo "${version}" > VERSION
  '' + lib.optionalString overrideEtc ''
    substituteInPlace agent/appconfig/constants_unix.go \
      --replace '"/etc/amazon/ssm/"' '"${placeholder "out"}/etc/amazon/ssm/"'
  '';
```
