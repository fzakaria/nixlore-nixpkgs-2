From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Wed, 28 Oct 2020 17:48:44 +0000
Message-ID: <100707.c718103207@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-718103207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure :) With a clone of Nixpkgs, I think this should work for you:

```
# git clone https://github.com/nixos/nixpkgs if needed
cd nixpkgs
git remote add doronbehar https://github.com/doronbehar/nixpkgs
git fetch doronbehar
git checkout doronbehar/pkg/kdeApplications/qt515
sudo nixos-rebuild switch -I nixpkgs=$PWD
```

You can also use `nixos-rebuild test` or `boot` if you feel it's more appropriate. It will take quiet some time and CPU to build all the new packages.
