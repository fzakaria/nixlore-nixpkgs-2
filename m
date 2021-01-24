From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk15-bootstrap: fix i686 build
Date: Sun, 24 Jan 2021 21:59:51 +0000
Message-ID: <101474.c766439607@nixpkgs.nixlore.dev>
In-Reply-To: <101474@nixpkgs.nixlore.dev>
References: <101474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101474#issuecomment-766439607
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is still needed. The tests mentioned above are still failing.

I took another go at building the packages and now also got similar segfaults as @andir.

The issue seems to be the used gcc version. I tried it with gcc 8, 9 and 10, and only the gcc8 build succeeds. When looking at the Debian build of `openjdk-12`, they also use at most [gcc8](https://salsa.debian.org/openjdk-team/openjdk/-/blob/openjdk-12/debian/rules#L286-287), so I switch the `opendk-12` build to `gcc8Stdenv`.

@andir Can you please try to build the new version with gcc8 again?
