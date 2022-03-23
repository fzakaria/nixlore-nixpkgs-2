From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: preserve top-level package.json resolutions field in workspace
Date: Wed, 23 Mar 2022 21:39:21 +0000
Message-ID: <128119.c1076846310@nixpkgs.nixlore.dev>
In-Reply-To: <128119@nixpkgs.nixlore.dev>
References: <128119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128119#issuecomment-1076846310
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil squashed and revised the message. 

There is also a follow up issue that has come up recently. The way `yarn2nix` creates separate `node_modules` for each package in a workspace leads to some issues. Basically the way that a dependency is resolved for one package might be different than if all the packages were considered together. It seems `yarn2nix` should really be generating a single `node_modules` for a workspace that is used for each package.
