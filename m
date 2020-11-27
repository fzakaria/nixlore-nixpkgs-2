From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Fri, 27 Nov 2020 03:04:56 +0000
Message-ID: <105078.rc531359978@nixpkgs.nixlore.dev>
In-Reply-To: <105078.patch.6c86b393aec3@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev> <105078.patch.6c86b393aec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#discussion_r531359978
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1255,7 +1255,7 @@ in {
>  
>    cnvkit = callPackage ../development/python-modules/cnvkit { };
>  
> -  coapthon3 = callPackage ../development/python-modules/coapthon3 { };
> +  coapthon3 = disabledIf isPy27 (callPackage ../development/python-modules/coapthon3 { });

Please do this in the package itself, e.g.:

```nix
  disabled = isPy27;
```

conventionally directly under the `version =`
