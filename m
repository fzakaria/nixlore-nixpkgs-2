From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.karton-core: 4.4.1 -> 5.0.0
Date: Mon, 08 Aug 2022 21:42:57 +0000
Message-ID: <185673.rc940689042@nixpkgs.nixlore.dev>
In-Reply-To: <185673.patch.8f39ebbaf98a@nixpkgs.nixlore.dev>
References: <185673@nixpkgs.nixlore.dev> <185673.patch.8f39ebbaf98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185673#discussion_r940689042
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karton-classifier/default.nix b/pkgs/development/python-modules/karton-classifier/default.nix
> @@ -27,17 +28,24 @@ buildPythonPackage rec {
> [...]
> -    pytestCheckHook
> +  pythonImportsCheck = [
> +    "karton.classifier"
>    ];
>  
> -  pythonImportsCheck = [ "karton.classifier" ];
> +  disabledTests = [
> +    "test_process_archive_ace"

```suggestion
    # tests expecting results from a different version of libmagic
    "test_process_archive_ace"
```
