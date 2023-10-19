From: "zDEFz" <zDEFz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging requests] CrossOver
Date: Thu, 19 Oct 2023 17:38:52 +0000
Message-ID: <209545.c1771436629@nixpkgs.nixlore.dev>
In-Reply-To: <209545@nixpkgs.nixlore.dev>
References: <209545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-1771436629
X-GitHub-Login: zDEFz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have contacted CodeWeavers and reached somebody, but they weren't sure what they need todo from their end. I asked again, this time with the issue that we cannot register the software because steam-run cannot run as sudo...

Other than that, the procedure to create the package from the derivation can be done for testing as follows:
```
mkdir crossover
cd crossover
nano default.nix
```
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.callPackage ./crossover.nix {}
```
`nano crossover.nix`
add the content of https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-1650166979
```
export NIXPKGS_ALLOW_UNFREE=1
nix-build
```
