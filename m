From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 25 Aug 2023 08:37:25 +0000
Message-ID: <225904.c1692987472@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1692987472
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar do you mind if I downgrade xsimd [11](https://github.com/NixOS/nixpkgs/pull/246200) to 10? Both xtensor and xtensor-python are failing for me with this message: [xtensor-stack/xtensor@`a948772`/CMakeLists.txt#L61-L75](https://github.com/xtensor-stack/xtensor/blob/a948772beafe18aa01835748ca4859cc643d7211/CMakeLists.txt#L61-L75)

You can create something like:

```
xsimd10 = xsimd.overrideAttrs(old: {
  version = "10.0";
  src = ...
};
