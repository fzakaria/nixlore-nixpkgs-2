From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Tue, 26 Jul 2022 21:30:26 +0000
Message-ID: <182058.c1196002656@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1196002656
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is your suggestion to not rename the package and make it work? Or have an eval to fail loudly? (that would still require a rename).
> 
> Having it fail loudly and then changing the name to unfail it sounds great.

Added a `pkgs/top-level/release.nix: disallow symbol clash between 'pkgs' and local jobs` change. When applied on `master` it fails as:

```
$ nix repl ./release.nix
error: jobs: Unexpected attribute collision between 'jobs' and 'pkgs': stdenvBootstrapTools
```

> I'm still astonished that Hydra doesn't send notifications of any kind [and people seem to be okay with that](https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1188269844). That is pretty demotivating.

That's probably worth discussing with infrastrusture team. Maybe in https://github.com/NixOS/nixos-org-configurations/issues/51? I personally would prefer an RSS feed for package state changes I care about. I don't trust email delivery.
