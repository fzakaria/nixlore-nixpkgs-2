From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 16 Mar 2022 11:57:32 +0000
Message-ID: <164372.rc827926584@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc827788585@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc827788585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r827926584
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0nl5j64b61jw4bkf29y51svjbndmqqrqx96yaip4vjzj2dx9ywm4";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  proxyVendor = true;
> +

Only works if sandboxing is disabled (default on darwin), fails if it is enabled (default on linux).
```
nix-build -A git-team --option sandbox true
this derivation will be built:
  /nix/store/l4hbz1p5v7qb2jszdq1k7dvadiab0spg-git-team-1.7.0.drv
building '/nix/store/l4hbz1p5v7qb2jszdq1k7dvadiab0spg-git-team-1.7.0.drv'...
unpacking sources
unpacking source archive /nix/store/df3ry1f7dfvvda1xiyw72hc0l479z0rk-source
source root is source
patching sources
configuring
building
Building subPackage .
go: github.com/fatih/color@v1.11.0: Get "https://proxy.golang.org/github.com/fatih/color/@v/v1.11.0.mod": dial tcp: lookup proxy.golang.org: no such host
go: downloading github.com/urfave/cli/v2 v2.3.0
go: downloading github.com/fatih/color v1.11.0
go: github.com/fatih/color@v1.11.0: Get "https://proxy.golang.org/github.com/fatih/color/@v/v1.11.0.mod": dial tcp: lookup proxy.golang.org: no such host
error: builder for '/nix/store/l4hbz1p5v7qb2jszdq1k7dvadiab0spg-git-team-1.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/df3ry1f7dfvvda1xiyw72hc0l479z0rk-source
       > source root is source
       > patching sources
       > configuring
       > building
       > Building subPackage .
       > go: github.com/fatih/color@v1.11.0: Get "https://proxy.golang.org/github.com/fatih/color/@v/v1.11.0.mod": dial tcp: lookup proxy.golang.org: no such host
       > go: downloading github.com/urfave/cli/v2 v2.3.0
       > go: downloading github.com/fatih/color v1.11.0
       > go: github.com/fatih/color@v1.11.0: Get "https://proxy.golang.org/github.com/fatih/color/@v/v1.11.0.mod": dial tcp: lookup proxy.golang.org: no such host
       For full logs, run 'nix log /nix/store/l4hbz1p5v7qb2jszdq1k7dvadiab0spg-git-team-1.7.0.drv'.
```
