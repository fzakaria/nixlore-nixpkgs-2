From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 14:19:24 +0000
Message-ID: <121713.rc628756602@nixpkgs.nixlore.dev>
In-Reply-To: <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev> <121713.patch.a521f93741bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#discussion_r628756602
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -0,0 +1,313 @@
> [...]
> +showT :: Show a => a -> Text
> +showT = Text.pack . show
> +
> +getBuildReports :: IO ()
> +getBuildReports = runReq defaultHttpConfig $ do
> +   -- GET request http response
> +   now <- liftIO getCurrentTime
> +   r <- req GET (https "hydra.nixos.org" /: "jobset" /: "nixpkgs" /: "haskell-updates" /: "evals") NoReqBody jsonResponse mempty

Please attach a user-agent header with identifying information also :). For example, a version number of this script.
