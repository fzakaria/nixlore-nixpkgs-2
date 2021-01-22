From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 22:44:18 +0000
Message-ID: <110473.rc562956061@nixpkgs.nixlore.dev>
In-Reply-To: <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562956061
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/cmd/create.go --subst-var-by glibc ${glibc}
> +  '';
> +
> +  vendorSha256 = "06s97kpbw40571jjp96jpld1qxb2frd4akcrwwxi1minvs24lb5p";
> +

Upstream sets a couple things via ldflags, `trimpath` is a default with `buildGoModule` and the others don't look to be relevant for us.

https://github.com/containers/toolbox/blob/master/src/go-build-wrapper#L30
https://github.com/containers/toolbox/commit/6ad9c631806961f3382646e2a3529ddd00967971

```nix
  buildFlagsArray = [
    "-ldflags=-X github.com/containers/toolbox/pkg/version.currentVersion=${version}"
  ];
```
