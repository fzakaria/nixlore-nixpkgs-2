From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with maturinBuildHook during cross-compilation
Date: Tue, 09 Mar 2021 20:22:34 +0000
Message-ID: <115601.c794405959@nixpkgs.nixlore.dev>
In-Reply-To: <115601@nixpkgs.nixlore.dev>
References: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601#issuecomment-794405959
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an update: I copied the `maturinBuildHook` shell code into my `default.nix`, and then edited it so that it passes an extra `--interpreter ${python.interpreter}` argument to the maturin command, and this is sufficient to get it to work!

I do not know _why_ this works, but it seems like `maturin`'s ability to auto-detect the python version by looking at the `PATH` doesn't work in some cross-compilation circumstances...?
