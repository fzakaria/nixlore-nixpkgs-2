From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Wed, 19 Apr 2023 08:20:43 +0000
Message-ID: <226447.c1514328912@nixpkgs.nixlore.dev>
In-Reply-To: <226447@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#issuecomment-1514328912
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the use case for `wrapR = true`? Can we remove it entirely?

Radian is used as a frontend to R, it's just a repl. The idea of `wrapR` is to just expose R with the same set of packages you pass onto radian so you don't have to create an extra R wrapper. This is done so that `RScript`, for example, has access to the same set of packages `radian` has.

The reason I added this in the first place was because all the folks I know who use `radian` expect it to behave similarly to their R environment. In contrast to, say, RStudio which has a separate package library, `radian` uses whatever your R installation already has available at that time.

`wrapR` is set to false by default so as to not break existing installations. If you wish to use separate sets of packages for vanilla R and radian, the default ensures you can do so. If you know you'll be using the same set of packages, just set `wrapR = true` and never worry about it again.
