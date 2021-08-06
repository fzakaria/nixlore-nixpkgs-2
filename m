From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mattermost: split and build webapp from source
Date: Fri, 06 Aug 2021 06:49:33 +0000
Message-ID: <126629.c894043334@nixpkgs.nixlore.dev>
In-Reply-To: <126629@nixpkgs.nixlore.dev>
References: <126629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126629#issuecomment-894043334
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small update on this.
I've tried with version 5.36.2 of mattermost. Even on local (so completely impure way of doing things) installing with yarn and building I get a failure. I get the same failure in the nix build.
Your approach is the right one here. The problem likely lies on using yarn vs npm.
The problem is that node2nix can't be used since upstream explicitely requires node16 to build and node2nix does not support node16 (I've had problems with it in the past).

It seems to me the only way here would be to go FOD.
