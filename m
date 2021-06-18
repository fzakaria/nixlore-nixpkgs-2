From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra failure] attribute 'elkPackages' missing, at /build/source/pkgs/tools/misc/logstash/6.x.nix:58:30
Date: Fri, 18 Jun 2021 01:28:00 +0000
Message-ID: <127274.c863664807@nixpkgs.nixlore.dev>
In-Reply-To: <127274@nixpkgs.nixlore.dev>
References: <127274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127274#issuecomment-863664807
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.elk` is only non-`{}` for `x86_64-linux`...

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/all-tests.nix#L115

...while logstash supports all Unix platforms:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/logstash/6.x.nix#L53

But if that's the cause, why would `find-tarballs.nix` suddenly start caring about other platforms?
