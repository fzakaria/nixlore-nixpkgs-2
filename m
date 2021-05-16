From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hetzner-kube: fix darwin build
Date: Sun, 16 May 2021 23:32:10 +0000
Message-ID: <123212.rc633154698@nixpkgs.nixlore.dev>
In-Reply-To: <123212.patch.154c7114989d@nixpkgs.nixlore.dev>
References: <123212@nixpkgs.nixlore.dev> <123212.patch.154c7114989d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123212#discussion_r633154698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hetzner-kube/default.nix b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
> @@ -25,6 +32,8 @@ buildGoModule rec {
>    ];
>  
>    postInstall = ''
> +    # Need a writable home, because it fails if unable to write config.
> +    export HOME=$PWD

```suggestion
    export HOME=$TMP
```
