From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libharu: use fetchFromGitHub and switch to pname
Date: Wed, 09 Jun 2021 13:20:12 +0000
Message-ID: <126338.rc648294101@nixpkgs.nixlore.dev>
In-Reply-To: <126338.patch.0b95a112a53e@nixpkgs.nixlore.dev>
References: <126338@nixpkgs.nixlore.dev> <126338.patch.0b95a112a53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126338#discussion_r648294101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libharu/default.nix b/pkgs/development/libraries/libharu/default.nix
> @@ -1,10 +1,13 @@
> [...]
> +  version = "2.3.0";
>  
> -  src = fetchzip {
> -    url = "https://github.com/libharu/libharu/archive/RELEASE_2_3_0.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "libharu";
> +    repo = pname;
> +    rev = "RELEASE_2_3_0";

```suggestion
    rev = "RELEASE_${lib.replaceStrings ["."] ["_"] version}";
```
