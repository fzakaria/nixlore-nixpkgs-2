From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: init at 3.0.1
Date: Sun, 06 Jun 2021 21:33:17 +0000
Message-ID: <125242.rc646190727@nixpkgs.nixlore.dev>
In-Reply-To: <125242.rc646047721@nixpkgs.nixlore.dev>
References: <125242@nixpkgs.nixlore.dev> <125242.rc646047721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125242#discussion_r646190727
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

Ok, figured it out, `pkgs/applications/virtualization/ignite/default.nix` was helpful.
