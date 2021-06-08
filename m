From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: init at 3.0.1
Date: Tue, 08 Jun 2021 18:56:05 +0000
Message-ID: <125242.rc647714069@nixpkgs.nixlore.dev>
In-Reply-To: <125242.rc647539263@nixpkgs.nixlore.dev>
References: <125242@nixpkgs.nixlore.dev> <125242.rc647539263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125242#discussion_r647714069
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubebuilder/default.nix b/pkgs/applications/networking/cluster/kubebuilder/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  subPackages = ["cmd" "pkg/..."];
> +
> +  preBuild = ''
> +    export buildFlagsArray+=("-ldflags=-X main.kubeBuilderVersion=v${version} \
> +        -X main.goos=$GOOS \
> +        -X main.goarch=$GOARCH \
> +        -X main.gitCommit=$(git rev-parse HEAD) \
> +        -X main.buildDate=$(git log -1 --date=iso-strict --format=%cd)")

Hmm, I could see setting `gitCommit` to the tag (`v${version}`) since that basically references the commit. If I don't set buildDate though, it will default to the UNIX epoch:

```
[nix-shell:~/Projects/nixpkgs]$ kubebuilder version
Version: main.version{KubeBuilderVersion:"v3.1.0", KubernetesVendor:"unknown", GitCommit:"$Format:%H$", BuildDate:"1970-01-01T00:00:00Z", GoOs:"linux", GoArch:"amd64"}
```

I didn't want to set the buildDate to "now" in the build, because that seems like it'd break reproducibility.

I could see the commit hash and timestamp of that commit hash (as a proxy for actual build time) as being more useful to a kubebuilder developer receiving a bug report from someone who installed this package. But, I'm also new here, this is my first Nix package. Is it bad to rely on the .git directory in Nix builds? Is it possible to do a shallow fetch (--depth=1, etc) to minimize the overhead? What would you recommend?
