From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: only set mainProgram if isExecutable
Date: Tue, 10 May 2022 05:13:54 +0000
Message-ID: <172094.c1121940016@nixpkgs.nixlore.dev>
In-Reply-To: <172094@nixpkgs.nixlore.dev>
References: <172094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172094#issuecomment-1121940016
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first I thought, wouldn't this be better solved in cabal2nix, but then I realized that it's possible to override `isExecutable` afterwards.

> Note that this is not 100% fool proof
as e.g. buildTarget in some cases should cause mainProgram to be unset,
but it's not really possible to determine this in the same way.

Is this worth adding a comment to remind and explain?
