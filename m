From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Sat, 16 Sep 2023 21:55:02 +0000
Message-ID: <252047.c1722324039@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1722324039
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here's my trace back on the quarto error:

It comes from [SessionQuarto.cpp](https://github.com/rstudio/rstudio/blob/1fb8c970fb212301ce2e91834f2b68deb7827169/src/cpp/session/modules/quarto/SessionQuarto.cpp#L125). Quarto version is actually detected later on in the function [readQuartoVersion](https://github.com/rstudio/rstudio/blob/1fb8c970fb212301ce2e91834f2b68deb7827169/src/cpp/session/modules/quarto/SessionQuarto.cpp#L94) by starting from the quarto binary path, going up 2 levels, and reading the share/version file. This is all in the nix derivation: so far so good.

What we have here, is a user installed quarto (i.e. not bundled with rstudio). It can be detected in one of two ways.

  1. [FilePath](https://github.com/rstudio/rstudio/blob/1fb8c970fb212301ce2e91834f2b68deb7827169/src/cpp/session/modules/quarto/SessionQuarto.cpp#L141C42-L141C53), which looks for quarto in ${PATH}. This is why symlinkJoin worked, because quarto was in the path
  2. [RSTUDIO_QUARTO](https://github.com/rstudio/rstudio/blob/1fb8c970fb212301ce2e91834f2b68deb7827169/src/cpp/session/modules/quarto/SessionQuarto.cpp#L143) environment variable. If I start RStudio from this branch with setting RSTUDIO_QUARTO to the quarto binary path, the warning disappears.

I think option 2 would be preferred, right? What would be the best way to achieve that? Is it OK to set this env var?  @nviets or @jbedo ?
