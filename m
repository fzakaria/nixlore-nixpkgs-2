From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2n: init at 2.8
Date: Sun, 11 Jul 2021 13:32:41 +0000
Message-ID: <129914.rc667482654@nixpkgs.nixlore.dev>
In-Reply-To: <129914.patch.2e090199f602@nixpkgs.nixlore.dev>
References: <129914@nixpkgs.nixlore.dev> <129914.patch.2e090199f602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129914#discussion_r667482654
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/n2n/default.nix b/pkgs/tools/networking/n2n/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # According to the README, some parts of the code significantly benefit from
> +  # compiler optimizations and platform features such as NEON, SSE and AVX.
> +  preferLocalBuild = true;
> +  CFLAGS="-O3 -march=native";
> +
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';

`make install` is ran by default in the `installPhase`, we only need to set the prefix correctly.
```suggestion
  PREFIX = placeholder "out";
```
Alternatively, `makeFlags` could be used.
