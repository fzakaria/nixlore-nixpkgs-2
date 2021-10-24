From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sun, 24 Oct 2021 20:46:00 +0000
Message-ID: <141959.r787550928@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#pullrequestreview-787550928
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this, I was not aware of this issue but have now verified locally that cross-compiled git uses incorrect shebangs because of SHELL_PATH.

To mitigate future regressions, how about adding something like this:

```
disallowedReferences = optionals (buildPlatform != hostPlatform) [
  stdenv.shell
]
```

Then the package will fail the build, instead of silently using bad shebangs
