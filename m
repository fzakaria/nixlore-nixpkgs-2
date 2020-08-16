From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Sun, 16 Aug 2020 16:29:53 +0000
Message-ID: <95605.rc471131920@nixpkgs.nixlore.dev>
In-Reply-To: <95605.patch.72483bb21607@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev> <95605.patch.72483bb21607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#discussion_r471131920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
> @@ -9,20 +9,23 @@
> [...]
>  
> -  propagatedBuildInputs = [ joblib matplotlib six scikitlearn decorator audioread resampy soundfile ];
> +  propagatedBuildInputs = [ joblib matplotlib six scikitlearn decorator audioread resampy soundfile pooch ];
>  
>    # No tests
> +  # 1. Internet connection is required
> +  # 2. Got error "module 'librosa' has no attribute 'version'"
>    doCheck = false;

This will catch the previous error
```suggestion
  doCheck = false;
  pythonImportsCheck = [ "librosa" ];
```
