From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: hack to make ofborg maintainer pings work again
Date: Fri, 10 Mar 2023 11:58:00 +0000
Message-ID: <219821.c1463700473@nixpkgs.nixlore.dev>
In-Reply-To: <219821@nixpkgs.nixlore.dev>
References: <219821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219821#issuecomment-1463700473
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Plus, the same issue also applies to essentially every other derivation in nixpkgs, that offloads certain things to an external file.

That's correct. I fixed it here because I'd like to get pinged when somebody updates a package I maintain, so it was rather selfish ;-)

But thanks for reminding me, I guess I'll bring this issue up to the Nixpkgs architecture team since that's a general problem (and I'm not sure how to globally fix that in a reasonable manner).

> I have no idea what horrible side effects that introduces^^

I just realized that `finalAttrs` is actually a pretty cool pattern because it ensures that you can override e.g. `version` and it gets properly applied everywhere. See for instance:
```nix
with import <nixpkgs> { };

(stdenv.mkDerivation rec {
  pname = "foo";
  version = "23";
  buildCommand = ''
    echo ${version} >$out
  '';
  preferLocalBuild = true;
}).overrideAttrs (_: { version = "24"; })
```
When you `nix-build` that, `$out` will be a file with `23` as content.

However when using `finalAttrs` like
```nix
with import <nixpkgs> { };

(stdenv.mkDerivation (final: {
  pname = "foo";
  version = "23";
  buildCommand = ''
    echo ${final.version} >$out
  '';
  preferLocalBuild = true;
})).overrideAttrs (_: { version = "24"; })
```
`$out` will be `24`. This was unintended by me, but it has the benefit that you can trivially override `version` in `overrideAttrs` now and the overriden version will be used everywhere.

Because of that I'd prefer the solution I implemented because of unintended, yet nice side-effects %)
