From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 20:50:28 +0000
Message-ID: <252012.c1696393136@nixpkgs.nixlore.dev>
In-Reply-To: <252012@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#issuecomment-1696393136
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started a nixpkgs-review run, but we should test the synctex functionality of the pdf viewers manually (or at least check whether they link against libsynctex), as they presumably just disable synctex support if libsynctex is unavailable and don't fail the build.

I don't see a reason for the core/core-big split other than some time saving when cross compiling (only core has to be built twice), but don't consider this a reason not to do the simplification as hydra won't cross-compile anyway.
