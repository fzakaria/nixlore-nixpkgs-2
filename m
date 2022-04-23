From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Sat, 23 Apr 2022 05:45:28 +0000
Message-ID: <168650.c1107373077@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1107373077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our [release.nix](https://github.com/NixOS/nixpkgs/blob/79d81ff4a8/pkgs/top-level/release.nix#L168) calls this `stdenvBootstrapTools`, so perhaps reuse the same name?

Done.
 
> This PR's code won't work on *-darwin.  Maybe that would be confusing, as we actually do have the tools for those platforms as well?  (and e.g. OfBorg does support the platforms)

Done.  Thanks for reminding me.  Since ofborg can build the darwin bootstrap-tools this PR should certainly accommodate that.

I looked into generalizing this further, but there really are only three bootstrap-files-builders: linux, darwin, and freebsd... and the freebsd builder doesn't appear to work anymore (I can't get `pkgsCross` to grok its system-double).

There wasn't an externally-visible way to invoke the "map this hostPlatform to the subdirectory of `pkgs/stdenv` that builds its boostrap-files" function in `pkgs/stdenv/default.nix`, and since there are only two working flavors right now I didn't think it was worthwhile to go refactoring `pkgs/stdenv/default.nix` in order to expose that.
