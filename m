From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Thu, 12 Jan 2023 04:54:39 +0000
Message-ID: <205584.rc1067698008@nixpkgs.nixlore.dev>
In-Reply-To: <205584.rc1067608326@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev> <205584.rc1067608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#discussion_r1067698008
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.8-bin.nix b/pkgs/development/compilers/julia/1.8-bin.nix
> @@ -1,5 +1,28 @@
> [...]
> +    # Tests require network access
> +    "Artifacts"
> +    "Downloads"
> +    "LazyArtifacts"
> +    "LibCURL"
> +    "LibGit2"
> +    "Sockets"
> +    "download"

Indeed they are, but by disabling them explicitly we are deviating from the upstream code path. The reason why we need to disable them explicitly is because of the flaky macOS sandboxing; thus I think these should be conditioned on `isDarwin` so that we can maintain upstream behaviour wherever possible.
