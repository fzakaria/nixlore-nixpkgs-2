From: "kevinushey" <kevinushey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio's visual markdown editor stays loading forever
Date: Fri, 29 Sep 2023 03:51:43 +0000
Message-ID: <210826.c1740270636@nixpkgs.nixlore.dev>
In-Reply-To: <210826@nixpkgs.nixlore.dev>
References: <210826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210826#issuecomment-1740270636
X-GitHub-Login: kevinushey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try to help. The main thing that stands out for this issue -- RStudio now bundles [Quarto](https://quarto.org/docs/download/), and uses the version of Pandoc bundled with Quarto -- hence the new path seen for `RSTUDIO_PANDOC`.

Perhaps the key bit is that the default Pandoc path is now read from here:

https://github.com/rstudio/rstudio/blob/7afe4f1a25b8426727c92ec7345e60c311238931/src/cpp/session/session-options.json#L713-L719

and also see how the Pandoc path is set here:

https://github.com/rstudio/rstudio/blob/7afe4f1a25b8426727c92ec7345e60c311238931/src/cpp/session/include/session/SessionConstants.hpp#L144-L148

Based on that, and given the patch in https://github.com/NixOS/nixpkgs/blob/b3818a46e686f24561a28eaa9fcf35e18b8d8e89/pkgs/applications/editors/rstudio/pandoc-nix-path.patch, I think both of the Pandoc path constants need to be patched.
