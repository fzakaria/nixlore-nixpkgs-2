From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.307.1 -> 2.308.0
Date: Wed, 16 Aug 2023 12:25:22 +0000
Message-ID: <249103.c1680509259@nixpkgs.nixlore.dev>
In-Reply-To: <249103@nixpkgs.nixlore.dev>
References: <249103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249103#issuecomment-1680509259
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the runner with a bunch of GitHub actions. Seem to work fine.

Note that the usefulness of `withNode16 = false` (the default) is severely limited at the moment. [Not even checking out a repository will work](https://github.com/actions/checkout/blob/96f53100ba2a5449eb71d2e6604bbcd94b9449b5/action.yml#L87).

If you still want to move ahead without Node 16 and feel adventurous:

```nix
{ pkgs, ... }:
{
  services.github-runners."my-runner" = {
    package = pkgs.github-runner.override {
      withNode16 = true;
      nodejs_16 = pkgs.nodejs_20;
    };
  };
}
```

This will link `$out/lib/externals/node16` to `$out/lib/externals/node20` which means that even actions with `runs.using: 'node16'` will use Node 20 as a runtime.
