From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv.mkDerivation: add -static to name if building statically
Date: Tue, 13 Apr 2021 11:16:14 +0000
Message-ID: <119317.c818655858@nixpkgs.nixlore.dev>
In-Reply-To: <119317@nixpkgs.nixlore.dev>
References: <119317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119317#issuecomment-818655858
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be better to fix this for all static packages, but this is a good temporary fix.

It should work for all static packages as long as their `hostPlatform` has `isStatic == true`. Apart from that as far as I know  there is no generic way of detecting this. The `enableStatic` input some packages take is a bit of a problem here, but unless we pass it to `mkDerivation` I don't think there's much we can do?!
