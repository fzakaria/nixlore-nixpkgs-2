From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack fails to build under aarch64 Darwin
Date: Thu, 23 Dec 2021 19:18:08 +0000
Message-ID: <140041.c1000485036@nixpkgs.nixlore.dev>
In-Reply-To: <140041@nixpkgs.nixlore.dev>
References: <140041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140041#issuecomment-1000485036
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue should be renamed "gfortran broken on aarch64-darwin"

cc @NixOS/darwin-maintainers. To summarize, we should set:

```nix
hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
```

In stdenv somehow.. Perhaps this should go here:

https://github.com/NixOS/nixpkgs/blob/436698cab9de492fb44205dacb8ca4a459e811a5/pkgs/build-support/cc-wrapper/add-hardening.sh#L18
