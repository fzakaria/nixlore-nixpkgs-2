From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 10:11:36 +0000
Message-ID: <121713.rc626439541@nixpkgs.nixlore.dev>
In-Reply-To: <121713.rc626403761@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.rc626403761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626439541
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

Yeas, right now it’s that way. I still think this is a huge win. I briefly tried to get the expression to include maintainers for top-level packages as well, but I met problems there. (Also it would probably make the script still slower. But I think it would be still okay.)
