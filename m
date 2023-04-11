From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 11 Apr 2023 22:55:51 +0000
Message-ID: <225513.c1504229515@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1504229515
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I've got it @benneti. I added a map of "package implications," so we can say that `PythonCall` being present requires us to also install `PyCall`. This plus some new environment variables makes `PythonPlot` work.

FWIW, there appear to be about 20 other packages in the General registry which use `CondaPkg.jl`. I think the principled way to deal with them would be to scan through them looking for `CondaPkg.toml` files, at the same time we do the artifact scan. But we could also just manually add things to `extra-python-packages.nix`.
