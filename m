From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JupyterLab build fail
Date: Sun, 14 Aug 2022 22:19:44 +0000
Message-ID: <186694.c1214459554@nixpkgs.nixlore.dev>
In-Reply-To: <186694@nixpkgs.nixlore.dev>
References: <186694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186694#issuecomment-1214459554
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's broken because of `nbclassic`:

https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.jupyterlab.x86_64-linux

https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.nbclassic.x86_64-linux

Looking at the commit range in the evaluation, it seems that it was broken by https://github.com/NixOS/nixpkgs/pull/181620 in https://github.com/NixOS/nixpkgs/commit/91e79004d17eeb146ec7a66d3ff59ca795735cb6.
