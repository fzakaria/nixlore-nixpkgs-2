From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 21:29:08 +0000
Message-ID: <153432.rc778400628@nixpkgs.nixlore.dev>
In-Reply-To: <153432.patch.ece7d0bbb010@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev> <153432.patch.ece7d0bbb010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#discussion_r778400628
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-toolbelt/default.nix b/pkgs/development/python-modules/requests-toolbelt/default.nix
> @@ -17,6 +18,14 @@ buildPythonPackage rec {
>      sha256 = "968089d4584ad4ad7c171454f0a5c6dac23971e9472521ea3b6d49d610aa6fc0";
>    };
>  
> +  patches = [
> +    # https://github.com/requests/toolbelt/pull/246
> +    (fetchpatch {
> +      url = "https://github.com/requests/toolbelt/commit/7188b06330e5260be20bce8cbcf0d5ae44e34eaf.patch";

```suggestion
      name = "fix-collections-abc-deprecation-warning.patch";
      url = "https://github.com/requests/toolbelt/commit/7188b06330e5260be20bce8cbcf0d5ae44e34eaf.patch";
```
