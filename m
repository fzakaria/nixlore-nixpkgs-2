From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Tue, 05 Apr 2022 17:08:01 +0000
Message-ID: <165846.rc843072536@nixpkgs.nixlore.dev>
In-Reply-To: <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r843072536
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,56 +1,31 @@
> [...]
> +      url = "ftp://ftp.infradead.org/pub/openconnect/openconnect-${version}.tar.gz";
> +      sha256 = "sha256-wUUjhMb3lrruRdTpGa4b/CgdbIiGLh9kaizFE/xE5Ys=";
> +    };
> +  };
>  
> -  src =
> -    if head then fetchFromGitLab {
> +  openconnect_unstable = common rec {

```suggestion
  openconnect_unstable = common {
```
Minor nitpick: rec is not needed.
