From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Tue, 28 Feb 2023 09:24:25 +0000
Message-ID: <207766.c1447842753@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1447842753
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will do later. I'm still trying to figure out what to do about older electron releases. Packaging fix releases for the previous release channels is much more complicated, because the underlying chromium  release channels don't receive fix/security updates anymore and thus there are no release tarballs for the chromium revisions.

For example:
Electron 20.3.12 uses Chromium 104.0.5112.124 while the last release is 104.0.5112.101
Electron 21.4.2 uses Chromium 106.0.5249.199 while the last release is 106.0.5249.119
Electron 22.3.1 uses Chromium 108.0.5359.215 while the last release is 108.0.5359.124

I see these options going forward

1. Only package the latest Electron version from source => we already said that is not really useful because lots of applications depend on a specific older version of Electron
2. Package older Electron releases with mismatching chromium revisions => potentially bad if people think they have the latest Electron fix release, but are actually missing important chromium security fixes that were never properly released in this chromium major version
3. Use gclient in a fixed-output derivation to fetch the chromium source code for unreleased revisions
4. Use an approach like [robotnix](https://github.com/danielfullmer/robotnix/blob/master/apks/chromium/mk-vendor-file.py) to generate a nix expression from the gclient DEPS file and obtain the exact versions of all dependencies individually in many smaller derivations
