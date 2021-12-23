From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack fails to build under aarch64 Darwin
Date: Thu, 23 Dec 2021 20:32:24 +0000
Message-ID: <140041.c1000512289@nixpkgs.nixlore.dev>
In-Reply-To: <140041@nixpkgs.nixlore.dev>
References: <140041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140041#issuecomment-1000512289
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably don't want to globally disable stack protector support, though; this only affects gfortran. Seems like we'd want to have the cc-wrapper for gfortran (on aarch64-darwin) to never inject the `stackprotector` options, either through a `wrapCCWith` option, or in the cc-wrapper.sh script itself.

Actually fixing whatever goes wrong in the toolchain would be preferable, of course.
