From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Mon, 12 Jun 2023 17:17:21 +0000
Message-ID: <234122.r1475421700@nixpkgs.nixlore.dev>
In-Reply-To: <234122@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#pullrequestreview-1475421700
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm failing to reproduce the failure on the staging commit this is based on. I don't have sandboxing enabled by default so I'm using this for testing:

```
nix-build --no-out-link --pure -A qtpass --option sandbox true --check
```

The `--check` is because there's a substitute available.
I suspect it's the sandboxing that's not working, rather than it not being a problem for the build. If I touch paths in my home directory from `postPatch` I still don't get a failure. I've tried with `qt5.qtbase` as well but the only error I get is `--check` failing because it's not deterministic apparently.

Is there a better way to test whether the sandboxing is active? And to reproduce the failure?
