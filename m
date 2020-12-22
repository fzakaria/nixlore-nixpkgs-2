From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Tue, 22 Dec 2020 23:23:39 +0000
Message-ID: <107302.rc547554364@nixpkgs.nixlore.dev>
In-Reply-To: <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev> <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#discussion_r547554364
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0l03ncs1x4lhgy0kf7bd1zq00md8fi93f8xq6k0ans4400divfzk";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  installPhase = ''
> +    mkdir -p $out/libexec/docker/cli-plugins
> +    install -m755 $GOPATH/bin/buildx $out/libexec/docker/cli-plugins/docker-buildx

```suggestion
    install -D $GOPATH/bin/buildx $out/libexec/docker/cli-plugins/docker-buildx
```
