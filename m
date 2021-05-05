From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 09:06:11 +0000
Message-ID: <121713.rc626398344@nixpkgs.nixlore.dev>
In-Reply-To: <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626398344
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -0,0 +1,233 @@
> [...]
> +         (_, 2, Just n, Just m) -> mempty{failedMaintainedDependencies = Seq.singleton (BuildName n id, m)}
> +         (_, 2, Just n, _) -> mempty{failedPackageDependencies = Seq.singleton (BuildName n id)}
> +         (_, 2, _, _) -> mempty{failedJobDependencies = Seq.singleton (BuildName jobName id)}
> +         (_, _, Just n, Just m) -> mempty{failedMaintainedBuilds = Seq.singleton (BuildName n id, m)}
> +         (_, _, Just n, _) -> mempty{failedPackageBuilds = Seq.singleton (BuildName n id)}
> +         _ -> mempty{failedJobBuilds = Seq.singleton (BuildName jobName id)}
> +     where
> +      jobName = fromMaybe job (Text.stripSuffix ".x86_64-linux" job)

Note that I'm still planning to enable `aarch64` and `x86_64-darwin`.
