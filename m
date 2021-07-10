From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volatility: Make the screenshot tool work
Date: Sat, 10 Jul 2021 00:51:32 +0000
Message-ID: <129772.rc667266809@nixpkgs.nixlore.dev>
In-Reply-To: <129772.patch.75af4b82bcac@nixpkgs.nixlore.dev>
References: <129772@nixpkgs.nixlore.dev> <129772.patch.75af4b82bcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129772#discussion_r667266809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/volatility/default.nix b/pkgs/tools/security/volatility/default.nix
> @@ -13,7 +13,7 @@ pythonPackages.buildPythonApplication rec {
>  
>    doCheck = false;
>  
> -  propagatedBuildInputs = [ pythonPackages.pycrypto pythonPackages.distorm3 ];
> +  propagatedBuildInputs = [ pythonPackages.pycrypto pythonPackages.distorm3 pythonPackages.pillow ];

```suggestion
  propagatedBuildInputs = with pythonPackages; [ pycrypto distorm3 pillow ];
```
