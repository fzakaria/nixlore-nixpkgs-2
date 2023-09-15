From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Fri, 15 Sep 2023 21:32:01 +0000
Message-ID: <252047.c1721885074@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1721885074
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not work for me currently:
> 
> > Error: pandoc version 1.12.3 or higher is required and was not found (see the help page ?rmarkdown::pandoc_available).

I figured out that pandoc is detected via the `RSTUDIO_PANDOC` envvar. But it should not point to `${pandoc}/bin/pandoc`, but to `${pandoc}/bin`. I'm trying to change it in the sessionConstants.hpp, let's see if that works. Maybe the same must be done with quarto?
