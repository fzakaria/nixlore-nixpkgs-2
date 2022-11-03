From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Thu, 03 Nov 2022 18:40:40 +0000
Message-ID: <196133.rc1013278261@nixpkgs.nixlore.dev>
In-Reply-To: <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1013278261
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -31,19 +42,33 @@ in
>      pname = "flutter";
>      version = "3.3.3";
>      dartVersion = "2.18.2";
> -    hash = "sha256-MTZeWQUp4/TcPzYIT6eqIKSPUPvn2Mp/thOQzNgpTXg=";
> +    flutterHash = {
> +      linux = "sha256-MTZeWQUp4/TcPzYIT6eqIKSPUPvn2Mp/thOQzNgpTXg=";
> +      aarch64-darwin = "sha256-apU+jgJgNZBAIffLjh6e6B5szwQsjjve3aVXZDPjD94=";

```suggestion
    flutterHash = rec {
      x86_64-linux = "sha256-MTZeWQUp4/TcPzYIT6eqIKSPUPvn2Mp/thOQzNgpTXg=";
      aarch64-linux = x86_64-linux;
      aarch64-darwin = "sha256-apU+jgJgNZBAIffLjh6e6B5szwQsjjve3aVXZDPjD94=";
```
