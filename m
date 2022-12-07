From: "njaremko" <njaremko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Wed, 07 Dec 2022 15:00:01 +0000
Message-ID: <202772.c1341092000@nixpkgs.nixlore.dev>
In-Reply-To: <202772@nixpkgs.nixlore.dev>
References: <202772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202772#issuecomment-1341092000
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the `railsExpress` patches? It's never made any sense to me that we enable those by default. Our default ruby build shouldn't have patches that change fundamental things about how Ruby works (there are patches that mess with GC stuff). It also prevents manually specifying versions of ruby that aren't in that `railsExpress` patchsets file.

I have to maintain my own branch to be able to use Ruby 3.0.5 with `useRailsExpress = false` as the (correct) default and 
```nix
if useRailsExpress then (import ./patchsets.nix {
  inherit patchSet useRailsExpress ops fetchpatch;
  patchLevel = ver.patchLevel;
}).${ver.majMinTiny} else []
```
