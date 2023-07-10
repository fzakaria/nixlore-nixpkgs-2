From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 10 Jul 2023 23:58:24 +0000
Message-ID: <225513.c1629892874@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1629892874
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package version error is another Julia 1.9 issue related to weak dependencies. It works on 1.8. Let me see if I can get the weak dependencies to resolve correctly.

> Failing to do so, every time you use `julia.withPackages ...` you may end up with different and potentially incompatible packages

On the contrary:
* Every time you use `julia.withPackages` with a given list of packages and a given registry snapshot, you will get the exact same result.
* This is *not* the case for starting with `Project.toml` in Julia, unless you also start with a fixed `Manifest.toml`. Julia's `Pkg.jl` will often automatically fetch new registry updates, which could easily give you different results for the same `Project.toml` at different times.

I don't mind allowing `Project.toml` as an input. It wouldn't be hard to support and it would be nice to enable the workflow where you pass in an existing one. It might make sense to do as a follow-up though, as this PR is getting rather large.

Also, I've been considering extending `julia.withPackages` to allow constraints, so that you could write something like `julia.withPackages ["Plots >= 1.9"]`. I think this would roughly bring feature parity with passing in a `Project.toml`.
