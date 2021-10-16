From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose2: init at 2.0.1
Date: Sat, 16 Oct 2021 15:42:38 +0000
Message-ID: <141366.rc730278792@nixpkgs.nixlore.dev>
In-Reply-To: <141366.patch.93ce08f883b4@nixpkgs.nixlore.dev>
References: <141366@nixpkgs.nixlore.dev> <141366.patch.93ce08f883b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141366#discussion_r730278792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -117,6 +117,10 @@ rec {
>          ++ optional (lvm2 == null) "exclude_graphdriver_devicemapper"
>          ++ optional (libseccomp != null) "seccomp";
>      });
> +
> +    plugins = optionals (buildxSupport) [ docker-buildx ]
> +      ++ optionals (composeSupport) [ docker-compose_2 ];

```suggestion
    plugins = optionals buildxSupport [ docker-buildx ]
      ++ optionals composeSupport [ docker-compose_2 ];
```
