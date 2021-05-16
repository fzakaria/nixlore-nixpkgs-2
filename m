From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-report.hs: small formatting changes
Date: Sun, 16 May 2021 07:44:43 +0000
Message-ID: <123069.rc633057025@nixpkgs.nixlore.dev>
In-Reply-To: <123069.rc632908215@nixpkgs.nixlore.dev>
References: <123069@nixpkgs.nixlore.dev> <123069.rc632908215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123069#discussion_r633057025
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

Oh, I might have figured this out.

When a package is marked as `broken`, you get an entry from `hydra-eval-jobs` that looks like this:

```json
{
  "haskell.compiler.native-bignum.ghcHEAD.aarch64-linux": {
    "error": "error: Failed to evaluate ghc-9.3.20210504: «broken»: is marked as broken"
  }
}
```
