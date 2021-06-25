From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrddin: init at 0.3.1
Date: Fri, 25 Jun 2021 15:23:35 +0000
Message-ID: <128113.rc658848756@nixpkgs.nixlore.dev>
In-Reply-To: <128113.patch.f9d39423e730@nixpkgs.nixlore.dev>
References: <128113@nixpkgs.nixlore.dev> <128113.patch.f9d39423e730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128113#discussion_r658848756
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/myrddin/default.nix b/pkgs/development/compilers/myrddin/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    bison
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's/-Werror//g' mk/c.mk

```suggestion
    sed -i 's/-Werror//g' mk/c.mk
```
slightly opinionated: maybe use `substitueInPlace` instead
