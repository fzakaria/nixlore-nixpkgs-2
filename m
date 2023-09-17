From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Sun, 17 Sep 2023 02:44:44 +0000
Message-ID: <252047.c1722374724@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1722374724
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great detective work! Based on [the logic](https://github.com/rstudio/rstudio/blob/1fb8c970fb212301ce2e91834f2b68deb7827169/src/cpp/session/modules/quarto/SessionQuarto.cpp#L154) you found in the source, RSTUDIO_QUARTO overrides Option 1.

If we went with Option 1, could we bump the PATH setting into rPackages.quarto so it would decouple the RStudio build from the library builds? Then only rstudioWrapper would rebuild when we update rPackages.quarto instead of the entire RStudio package. @jbedo - what do you think?
