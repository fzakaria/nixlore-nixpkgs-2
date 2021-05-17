From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.blockbook-frontend fails to build
Date: Mon, 17 May 2021 14:59:55 +0000
Message-ID: <122215.c842395954@nixpkgs.nixlore.dev>
In-Reply-To: <122215@nixpkgs.nixlore.dev>
References: <122215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122215#issuecomment-842395954
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are "fine". It's the main [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/blockbook/default.nix) that's causing the issues (failing to build) and it was not working for some time now (as I've discovered also [here](https://github.com/NixOS/nixpkgs/pull/118442)).

I did some initial debugging and [this PR](https://github.com/NixOS/nixpkgs/pull/116447) broke the [build](https://hydra.nixos.org/build/139579720).

I've notified upstream but I guess there's little I can do about it so it either gets fixed or we should remove the package altogether.
