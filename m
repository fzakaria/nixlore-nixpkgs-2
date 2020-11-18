From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kube3d: increase discoverability
Date: Wed, 18 Nov 2020 15:36:23 +0000
Message-ID: <99563.c729760638@nixpkgs.nixlore.dev>
In-Reply-To: <99563@nixpkgs.nixlore.dev>
References: <99563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99563#issuecomment-729760638
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you convert buildFlagsArray to an array?

IMO it makes more sense for me that something called an "Array" actually be an array. I'm not sure if there are any other advantages or disadvantages that are more substantial.
I've never had any issues like the one you mentioned. Just from scanning it I'm not sure what's wrong with the concat output

```bash
λ BOB=("a" "b" "c")
λ echo "${BOB[@]}"
a b c
```

```bash
λ BUILDFLAGSARRAY=("-tags" "netgo" "-ldflags='-w -X PACKAGE.gitTag=VERSION'")
λ echo "${BUILDFLAGSARRAY[@]}" # notwrapped in 'quotes'
-tags netgo -ldflags='-w -X PACKAGE.gitTag=VERSION'
```

`-tags netgo -ldflags='-w -X PACKAGE.gitTag=VERSION'` looks fine to me, and at the very least it's working for k3d

> Why did you replaced `stdenv.lib` with `lib`?

If `stdenv` is only being used for `stdenv.lib` then why not just grab `lib` directly like many other golang packages. If `stdenv` was being used for additional things it'd make sense to keep it like it was.
