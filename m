From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: add missing build inputs: setuptools, wheel
Date: Wed, 25 Jan 2023 13:42:53 +0000
Message-ID: <212602.c1403641002@nixpkgs.nixlore.dev>
In-Reply-To: <212602@nixpkgs.nixlore.dev>
References: <212602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212602#issuecomment-1403641002
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Checking the trace, it seems to fail during wheel building. Looking at the expression, it seems the build system is not added. It does manage to get access to it via the runtime dependencies (`propagatedBuildInputs`), at least on other platforms, but that's not how it is supposed to be.

You can add instead of your current fix
```nix
nativeBuildInputs = [
  setuptools
  wheel
];
```
to solve this.

Also please follow the contribution guidelines when it comes to the commit title.
