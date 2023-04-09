From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Sun, 09 Apr 2023 07:13:42 +0000
Message-ID: <225349.c1501060207@nixpkgs.nixlore.dev>
In-Reply-To: <225349@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#issuecomment-1501060207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to make sure that I'm not misunderstanding, you'd be okay with the current behaviour if it's documented?

I'm open for negotiation :)

> I'd be open to reconsidering the postBuild change from https://github.com/NixOS/nixpkgs/pull/212800 as it's only been a couple of months but I'd be very reluctant to change the preBuild behaviour as it's been like that for almost three years.

My change doesn't remove the _ability_ to change the behavior of the go-modules derivation. It only changes the API. I think it's worth it as the control over the `vendor/` generation should be separated from the control of the main build, IMO.

We can iterate all packages that use `preBuild` (83 all together) and test whether their `preBuild` should be changed to `modPreBuild` - to preserve the `vendorSha256`. I suspect almost all of them won't need such change, have a look at:

```
git grep -A4 "preBuild = ''" $(git grep -l buildGoModule)
```
