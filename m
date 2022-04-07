From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 07 Apr 2022 11:08:10 +0000
Message-ID: <166858.rc845007282@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r845007282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/lxd.nix b/pkgs/tools/admin/lxd/lxd.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # required for go-dqlite. See: https://github.com/lxc/lxd/pull/8939
> +    export CGO_LDFLAGS_ALLOW="(-Wl,-wrap,pthread_create)|(-Wl,-z,now)"
> +
> +    makeFlagsArray+=("-tags libsqlite3")
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --bash --name lxd go/src/github.com/lxc/lxd/scripts/bash/lxd-client

```suggestion
    installShellCompletion --cmd lxd --bash go/src/github.com/lxc/lxd/scripts/bash/lxd-client
```
