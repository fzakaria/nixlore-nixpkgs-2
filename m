From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Wed, 05 May 2021 09:03:05 +0000
Message-ID: <121713.rc626396177@nixpkgs.nixlore.dev>
In-Reply-To: <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r626396177
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -0,0 +1,233 @@
> [...]
> +getBuildReports = runReq defaultHttpConfig $ do
> +   -- GET request http response
> +   now <- liftIO getCurrentTime
> +   r <- req GET (https "hydra.nixos.org" /: "jobset" /: "nixpkgs" /: "haskell-updates" /: "evals") NoReqBody jsonResponse mempty
> +   let eval = Seq.lookup 0 . evals $ (responseBody r :: JobsetEvals)
> +   eval & maybe (liftIO $ putStrLn "No Evalution found") \eval -> do
> +      (buildReports :: Seq Build) <- forM (builds eval) \buildId ->
> +         responseBody <$> req GET (https "hydra.nixos.org" /: "build" /: showT buildId) NoReqBody jsonResponse mempty

I think this should retry on failure a few times. Hydra has the habit of randomly 500ing on you.
