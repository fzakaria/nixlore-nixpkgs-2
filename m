From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-report.hs: small formatting changes
Date: Sun, 16 May 2021 00:56:50 +0000
Message-ID: <123069.rc633024153@nixpkgs.nixlore.dev>
In-Reply-To: <123069.rc632908215@nixpkgs.nixlore.dev>
References: <123069@nixpkgs.nixlore.dev> <123069.rc632908215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123069#discussion_r633024153
X-GitHub-Login: cdepillabout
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

Ah, yeah, I was wondering if that was the case!

I'll revert this part, make sure it still runs, and merge this PR in.
