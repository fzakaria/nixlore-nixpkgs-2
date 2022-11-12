From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Sat, 12 Nov 2022 05:32:25 +0000
Message-ID: <200470.c1312373446@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1312373446
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw this mentioned on Discourse and thought I would try converting the FoundryVTT [flake][1] I maintain over to `buildNpmPackage` from `node2nix`. It went mostly smoothly, but I ran into a few issues. One is minor. I think the other was also reported in #189539.

* I ran into trouble with the `src`. FoundryVTT is distributed as a zip file, so it took some time to figure out what I needed to override to let it unpack properly in `fetchNpmDeps`.
* FoundryVTT uses a private fork of pdfjs. The source of their fork is available on GitHub, but the package itself is not. I work around this by changing the `package.json` to reference the GitHub fork, but that doesn’t work with `buildNpmPackage`. I get the following error and have to use that URL instead of the repo on GitHub.

```
Error: request to https://codeload.github.com/foundryvtt/pdfjs/tar.gz/2196ae9bcbd8d6a9b0b9c493d0e9f3aca13f2fd9 failed: cache mode is 'only-if-cached' but no cached response is available.
```

The revised flake is available at the [buildNpmPackage-PoC branch][2] of my repo for reference.

[1]: https://github.com/reckenrode/nix-foundryvtt
[2]: https://github.com/reckenrode/nix-foundryvtt/tree/buildNpmPackage-PoC
