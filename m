From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: multiple version support
Date: Thu, 23 Mar 2023 14:05:56 +0000
Message-ID: <222423.c1481260639@nixpkgs.nixlore.dev>
In-Reply-To: <222423@nixpkgs.nixlore.dev>
References: <222423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222423#issuecomment-1481260639
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TyberiusPrime - thanks for sharing nixR because I hadn't seen your work previously and we have similar goals. I would also like to achieve snapshoting with composable versions of R and CRAN dates in the same fashion as you're doing in nixR in order to support multiple versions, e.g.

```
    ltsPackage = nixR_41."2022-04-27" ["dpylr" "ggplot2"];
    currentPackage = nixR_42."2023-06-27" ["dpylr" "ggplot2"];
    latestPackage = nixR_42."2023-07-27" ["dpylr" "ggplot2"];
```

My PR here was meant to be the first step towards building that system directly into r-modules. Flakes accomplish something similar, but I'd really like to have the functionality directly in nixpkgs. You can imagine hot swapping the .libPaths within a single R_42 session.

Are you and @jbedo open to that approach?
