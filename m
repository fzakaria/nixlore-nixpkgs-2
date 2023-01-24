From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 20:28:01 +0000
Message-ID: <212460.c1402596360@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402596360
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build the `murmur` package correctly when the `environment.noXlibs` variable is active. 

Okay, that would make sense, but it already builds fine on `nixos-unstable` (@https://github.com/NixOS/nixpkgs/commit/1b1f50645af2a70dc93eae18bfd88d330bfbcf7f ) without your change, so I think maybe something else in your config is breaking it:

```
$ git show --oneline -q
1b1f50645af (HEAD -> nixos-unstable, origin/nixos-unstable) Merge pull request #206496 from r-ryantm/auto-update/garble
$ nix-build -E 'with import ./. {}; (nixos { environment.noXlibs = true; boot.isContainer = true; system.build.a = pkgs.murmur;}).a'
/nix/store/cqlxav1yhac52qi1zl7fa9rdfqv66v8a-murmur-1.4.287
```

If you run that in your `nixpkgs` *without* this PR applied do you also get a successful build?
