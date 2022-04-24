From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prboom-plus: init at 2.6.2
Date: Sun, 24 Apr 2022 15:58:09 +0000
Message-ID: <170092.r951220887@nixpkgs.nixlore.dev>
In-Reply-To: <170092@nixpkgs.nixlore.dev>
References: <170092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170092#pullrequestreview-951220887
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! This seems to be working perfectly :+1: 

Seeing how the [original prboom](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/games/prboom/default.nix) is both unmaintained, and there hasn't been a release [since 2008](http://prboom.sourceforge.net/), I think we should remove it from nixpkgs and replace it with this fork. You could remove the derivation and add a message explaining it's been removed to `pkgs/top-level/aliases.nix` in a seperate commit.

Also, could we maybe run unit tests with `doCheck = true;`? It looks like they do [exist upstream](https://github.com/coelckers/prboom-plus/tree/master/prboom2/tests).
