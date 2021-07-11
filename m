From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2n: init at 2.8
Date: Sun, 11 Jul 2021 16:24:16 +0000
Message-ID: <129914.rc667504853@nixpkgs.nixlore.dev>
In-Reply-To: <129914.patch.2e090199f602@nixpkgs.nixlore.dev>
References: <129914@nixpkgs.nixlore.dev> <129914.patch.2e090199f602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129914#discussion_r667504853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/n2n/default.nix b/pkgs/tools/networking/n2n/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  preConfigure = ''
> +    patchShebangs autogen.sh
> +    ./autogen.sh
> +  '';
> +
> +  # According to the README, some parts of the code significantly benefit from
> +  # compiler optimizations and platform features such as NEON, SSE and AVX.
> +  preferLocalBuild = true;

```suggestion
```

This is meant to be used for ```This is appropriate for trivial builders where the cost of doing a download or remote build would exceed the cost of building locally.``` according to the nix docs. There are config flags for AVX if you really care about this feature.
