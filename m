From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-report.hs: small formatting changes
Date: Sat, 15 May 2021 07:11:04 +0000
Message-ID: <123069.rc632908215@nixpkgs.nixlore.dev>
In-Reply-To: <123069.patch.4ac4ced4705f@nixpkgs.nixlore.dev>
References: <123069@nixpkgs.nixlore.dev> <123069.patch.4ac4ced4705f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123069#discussion_r632908215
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

The only substantial change I made here was to change 

```haskell
newtype Maintainers = Maintainers {maintainers :: Maybe Text}
```
to
```haskell
newtype Maintainers = Maintainers {maintainers :: Text}
```

This seemed to be okay, since `hydra-eval-jobs` has a `maintainer` for every job.  For jobs without a maintainer, an empty string is used (not the value `null`).
