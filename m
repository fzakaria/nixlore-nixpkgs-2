From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 10:17:10 +0000
Message-ID: <121713.rc626442792@nixpkgs.nixlore.dev>
In-Reply-To: <121713.rc626403761@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.rc626403761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626442792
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

Oh, btw. This goes actually back to the question I asked you in discord. The most principled way to do this would be to write a nix-expression that takes the job list from our test job, iterates over that and queries the maintainers for that. Than we can be sure that we know the maintainers for every job.
