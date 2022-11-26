From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python `optional-dependencies` build-time support
Date: Sat, 26 Nov 2022 18:55:24 +0000
Message-ID: <202948.c1328097197@nixpkgs.nixlore.dev>
In-Reply-To: <202948@nixpkgs.nixlore.dev>
References: <202948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202948#issuecomment-1328097197
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I am specifically referring to derivations that end users will interact with (applications mainly), not modules used by other python projects/derivations. The difference is that while another python module/application/etc can enable extras by depending on `dask[complete]`, a derivation building a final package that isn't used as a python dependency cannot.

So this is mainly useful for `buildPythonApplication` (and hybrid `toPythonApplication` modules probably too, as well as modules that act as dynamic plugins rather than dependencies). For example, a python application might optionally support sqlite as a database backend, and mark it as an optional feature. Even though you can just shove the dependencies into `propagatedBuildInputs` anyway and it will be in the closure/PYTHONPATH, you lose various checks and safety that can result in runtime failures (but successful builds).

Thanks for pointing that out though, it is relevant and helpful!
