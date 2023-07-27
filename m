From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: 5.15 -> 5.16, update URLs and statically compile tools
Date: Thu, 27 Jul 2023 03:00:21 +0000
Message-ID: <244348.rc1275679924@nixpkgs.nixlore.dev>
In-Reply-To: <244348.patch.4635b36ac862@nixpkgs.nixlore.dev>
References: <244348@nixpkgs.nixlore.dev> <244348.patch.4635b36ac862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244348#discussion_r1275679924
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -52,10 +49,16 @@ buildGoModule rec {
> [...]
> +    # required for go-dqlite. See: https://github.com/canonical/lxd/pull/8939
>      export CGO_LDFLAGS_ALLOW="(-Wl,-wrap,pthread_create)|(-Wl,-z,now)"
>    '';
>  
> +  # build static binaries similar to upstream: https://github.com/canonical/lxd/blob/b36fa671ab5c1befb3a1bd62954936437af5401f/Makefile#L34-L35
> +  postBuild = ''
> +    CGO_ENABLED=0 go install -v -tags netgo ./lxd-migrate
> +    CGO_ENABLED=0 go install -v -tags agent,netgo ./lxd-agent

```suggestion
    make lxd-agent lxd-migrate
```
