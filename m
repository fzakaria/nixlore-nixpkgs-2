From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rootless Docker service
Date: Thu, 16 Dec 2021 23:22:59 +0000
Message-ID: <150774.rc770988398@nixpkgs.nixlore.dev>
In-Reply-To: <150774.patch.b4703e11afbc@nixpkgs.nixlore.dev>
References: <150774@nixpkgs.nixlore.dev> <150774.patch.b4703e11afbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150774#discussion_r770988398
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -77,6 +77,8 @@ rec {
>  
>        extraPath = optionals (stdenv.isLinux) (makeBinPath [ iproute2 iptables e2fsprogs xz xfsprogs procps util-linux git ]);
>  
> +      extraUserPath = optionals (stdenv.isLinux) (makeBinPath [ rootlesskit slirp4netns fuse-overlayfs ]);

```suggestion
      extraUserPath = optionals (stdenv.isLinux && !clientOnly) (makeBinPath [ rootlesskit slirp4netns fuse-overlayfs ]);
```

Not the end of the world, but keeps the build closure lean(ish) for the client-only build.
