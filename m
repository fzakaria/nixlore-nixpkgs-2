From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/tools: switch to fetchFromGitHub part 1
Date: Mon, 20 Sep 2021 14:27:32 +0000
Message-ID: <138551.rc712220097@nixpkgs.nixlore.dev>
In-Reply-To: <138551.patch.02c1bcfc38d9@nixpkgs.nixlore.dev>
References: <138551@nixpkgs.nixlore.dev> <138551.patch.02c1bcfc38d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138551#discussion_r712220097
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tracebox/default.nix b/pkgs/tools/networking/tracebox/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -  src = fetchzip {
> -    url = "https://github.com/tracebox/tracebox/archive/v${version}.zip";
> -    sha256 = "0gxdapm6b5a41gymi1f0nr2kyz70vllnk10085yz3pq527gp9gns";
> +  src = fetchFromGitHub {
> +    owner = "tracebox";
> +    repo = "tracebox";
> +    rev = "v${version}";
> +    hash = "sha256-Jn0+MwdySzLf4bB19/hnPyj0pHlHGfYGozUXwue5Wbg=";

```suggestion
    hash = "sha256-0gxdapm6b5a41gymi1f0nr2kyz70vllnk10085yz3pq527gp9gns";
```

Should fix:

```
hash mismatch in fixed-output derivation '/nix/store/mwqah066vly6xpkygmiplzmpyd66sysa-source':
  wanted: sha256:1f2rp7kw45rmlc3gc6a7g6jg8a1zczwgfxdhw7gk4jvj0wrkwz96
  got:    sha256:0gxdapm6b5a41gymi1f0nr2kyz70vllnk10085yz3pq527gp9gns
copying path '/nix/store/c2drrqdw6wc3n65fa875643v0xyd0imx-python3.9-pytest-django-4.4.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/jl43mkbdy4nvfwv32sxici3y2nyl84d0-tracebox-0.2.drv': 1 dependencies couldn't be built
```
