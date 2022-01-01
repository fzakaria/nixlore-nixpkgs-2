From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Sat, 01 Jan 2022 13:37:21 +0000
Message-ID: <110473.rc777110073@nixpkgs.nixlore.dev>
In-Reply-To: <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r777110073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    substituteInPlace src/cmd/create.go --subst-var-by glibc ${glibc}
> +  '';
> +
> +  vendorSha256 = "06s97kpbw40571jjp96jpld1qxb2frd4akcrwwxi1minvs24lb5p";
> +
> +  buildFlagsArray = [
> +    "-ldflags=-X github.com/containers/toolbox/pkg/version.currentVersion=${version}"
> +  ];

```suggestion
  ldflags = [
    "-X github.com/containers/toolbox/pkg/version.currentVersion=${version}"
    "-s" "-w"
  ];
```
