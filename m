From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 11:02:02 +0000
Message-ID: <121713.rc626468553@nixpkgs.nixlore.dev>
In-Reply-To: <121713.rc626403761@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.rc626403761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626468553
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

You can achieve that by running `hydra-eval-jobs` and using its json output. It only returns emails for the maintainers field however, but this should be enough to find the github name in most cases.
