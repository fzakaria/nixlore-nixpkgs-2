From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Fri, 07 May 2021 12:30:05 +0000
Message-ID: <121713.rc628171141@nixpkgs.nixlore.dev>
In-Reply-To: <121713.rc626403761@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.rc626403761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r628171141
X-GitHub-Login: maralorn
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

Done, we now find maintainers for all jobs.
