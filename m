From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyyaml: 5.4.1.1 -> 6.0
Date: Wed, 12 Jan 2022 11:57:11 +0000
Message-ID: <145807.c1010970692@nixpkgs.nixlore.dev>
In-Reply-To: <145807@nixpkgs.nixlore.dev>
References: <145807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145807#issuecomment-1010970692
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks 3.x and 4.0 of mongodb because it uses a older version of `scons` that is not compatible with python 3+ to build
```
nix-build -A mongodb-3_6              
error: PyYAML-6.0 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```

Can confirm that https://github.com/NixOS/nixpkgs/pull/154653/commits/c3823fb0d88d2ec6a4e0e81d27a8cbb23b498432 unbreaks mongodb-4_0 and mongodb-3_6
