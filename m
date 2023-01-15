From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: init
Date: Sun, 15 Jan 2023 19:49:34 +0000
Message-ID: <210790.c1383235762@nixpkgs.nixlore.dev>
In-Reply-To: <210790@nixpkgs.nixlore.dev>
References: <210790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210790#issuecomment-1383235762
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that seems like a good idea. An additional option for a `binaryName` parameter may also do the trick.

`lib.getExe` gets the `meta.mainProgram` attr on the package (falling back to the package name if absent), so it should be able to stand in for all intended use-cases. But I also don't feel strongly either way so someone else can argue to include such an option as well

Edit: And if using `lib.getExe`, someone can just override `meta.mainProgram` if they really need on the package instead of specifying it as a module attr
