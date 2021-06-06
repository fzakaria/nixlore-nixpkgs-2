From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: init at 3.0.1
Date: Sun, 06 Jun 2021 19:54:20 +0000
Message-ID: <125242.rc646179353@nixpkgs.nixlore.dev>
In-Reply-To: <125242.rc646047721@nixpkgs.nixlore.dev>
References: <125242@nixpkgs.nixlore.dev> <125242.rc646047721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125242#discussion_r646179353
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubebuilder/default.nix b/pkgs/applications/networking/cluster/kubebuilder/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make build
> +    mkdir -p $out/bin
> +    cp bin/kubebuilder $out/bin
> +    runHook postBuild
> +  '';

Done... but I'm still trying to figure out how to initialize these variables from `buildFlagsArray` (kubebuilder Makefile excerpt):

```
    -X main.gitCommit=$(shell git rev-parse HEAD) \
    -X main.buildDate=$(shell date -u +'%Y-%m-%dT%H:%M:%SZ') \
```

`main.gitCommit` should be doable (and reproducible), I just need to figure out how to evaluate a shell command into a build-time variable.

Perhaps `main.buildDate` just needs to be left out, or set to a fixed time for reproducibility? I can see how it's useful to the upstream developer to know when the binary was built, how does Nix generally approach these kinds of values in builds? Considering taking the timestamp of the git commit used above.
