From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Fri, 28 Jul 2023 22:55:30 +0000
Message-ID: <245269.c1656417726@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1656417726
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why RStudio isn't happy with the quarto an pandoc paths. The patch appears to be working correctly inside of SessionConstants.hpp:

```
#ifdef QUARTO_ENABLED
# define kDefaultPandocPath        "/nix/store/z7304ayw334d6cfr8aljfsdhrmx88k73-pandoc-2.19.2/bin/pandoc"
#else
# define kDefaultPandocPath        "bin/pandoc"
#endif

#define kDefaultQuartoPath         "/nix/store/mam9h964gjjwl8pq81lwa99mmh5z9wcd-quarto-1.2.475/bin/quarto"
#define kDefaultRsclangPath        "bin/rsclang"
```
