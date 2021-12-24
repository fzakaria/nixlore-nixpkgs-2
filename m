From: "laura-dietz" <laura-dietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Placeholder "out"/passAsFile issue
Date: Fri, 24 Dec 2021 21:54:18 +0000
Message-ID: <135438.c1000937649@nixpkgs.nixlore.dev>
In-Reply-To: <135438@nixpkgs.nixlore.dev>
References: <135438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135438#issuecomment-1000937649
X-GitHub-Login: laura-dietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to still be reproducible with `nix-2.5.1`:
```
$ cat $(nix-build -E 'with (import <nixpkgs> {}); stdenv.mkDerivation { name = "test"; buildCommand = "echo ${placeholder "out"} > $out"; passAsFile = "buildCommand"; }')
/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9
```
