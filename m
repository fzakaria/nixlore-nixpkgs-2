From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dagger: 0.2.36 -> 0.3.7
Date: Mon, 12 Dec 2022 11:26:29 +0000
Message-ID: <205756.c1346314508@nixpkgs.nixlore.dev>
In-Reply-To: <205756@nixpkgs.nixlore.dev>
References: <205756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205756#issuecomment-1346314508
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating the sha256 `nix-build -A dagger` fails with:
```
this derivation will be built:
  /nix/store/db70ky9njbakqgl802dpnfbygqjv3g3x-dagger-0.3.7.drv
building '/nix/store/db70ky9njbakqgl802dpnfbygqjv3g3x-dagger-0.3.7.drv'...
unpacking sources
unpacking source archive /nix/store/21crn7xb10n6d2b13smwb58h8yn111bk-source
source root is source
patching sources
configuring
building
Building subPackage ./cmd/dagger
go: -mod may only be set to readonly when in workspace mode, but it is set to "vendor"
        Remove the -mod flag to use the default readonly value,
        or set GOWORK=off to disable workspace mode.
error: builder for '/nix/store/db70ky9njbakqgl802dpnfbygqjv3g3x-dagger-0.3.7.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/21crn7xb10n6d2b13smwb58h8yn111bk-source
       > source root is source
       > patching sources
       > configuring
       > building
       > Building subPackage ./cmd/dagger
       > go: -mod may only be set to readonly when in workspace mode, but it is set to "vendor"
       >         Remove the -mod flag to use the default readonly value,
       >        or set GOWORK=off to disable workspace mode.
       For full logs, run 'nix log /nix/store/db70ky9njbakqgl802dpnfbygqjv3g3x-dagger-0.3.7.drv'.
```
