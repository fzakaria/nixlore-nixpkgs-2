From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-report.hs: small formatting changes
Date: Sat, 15 May 2021 13:22:16 +0000
Message-ID: <123069.rc632949099@nixpkgs.nixlore.dev>
In-Reply-To: <123069.rc632908215@nixpkgs.nixlore.dev>
References: <123069@nixpkgs.nixlore.dev> <123069.rc632908215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123069#discussion_r632949099
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -132,30 +130,104 @@ getBuildReports = runReq defaultHttpConfig do
> [...]
> -   pure $ hydraJobs & Map.mapMaybe (nonEmpty . mapMaybe (`Map.lookup` handlesMap) . Text.splitOn ", " . fromMaybe "" . maintainers)
> -  where
> -   get c p i e = readProcess c p i <&> \x -> either (error . (<> " Raw:'" <> take 1000 x <> "'") . (e <>)) Prelude.id . eitherDecodeStrict' . encodeUtf8 . Text.pack $ x
> +   hydraJobs :: HydraJobs <-
> +      readJSONProcess hydraEvalCommand hydraEvalParams "" "Failed to decode hydra-eval-jobs output: "
> +   handlesMap :: EmailToGitHubHandles <-
> +      readJSONProcess handlesCommand handlesParams handlesExpression "Failed to decode nix output for lookup of github handles: "
> +   pure $ Map.mapMaybe (nonEmpty . mapMaybe (`Map.lookup` handlesMap) . Text.splitOn ", " . maintainers) hydraJobs

I see your point. But this had been a `Text` before and I specifically changed this because there were cases where this invariant did not hold. (I am not sure why and when exactly, but there was a case where a job had not maintainer field.) So I think being a bit lenient at this point is probably the more stable solution.
