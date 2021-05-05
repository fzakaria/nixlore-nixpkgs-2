From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 09:14:42 +0000
Message-ID: <121713.rc626403761@nixpkgs.nixlore.dev>
In-Reply-To: <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626403761
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -0,0 +1,233 @@
> [...]
> +
> +getMaintainerMap :: IO MaintainerMap
> +getMaintainerMap = do
> +   nixOutput <- readProcess command params maintainersQuery
> +   pure $ fromMaybe (error "Failed to decode MaintainerMap") (decodeStrict' (ByteString.pack nixOutput))
> +
> +buildSummary :: MaintainerMap -> Seq Build -> StatusSummary
> +buildSummary maintainerMap = foldMap toSummary

This means we can't ping maintainers of top-level packages who have a maintainer? Some packages use the `haskellPackages` infrastructure, but have a dedicated nix expression outside of `haskellPackages`.
