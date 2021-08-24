From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: binaries produced by writeHaskell are killed on startup
Date: Tue, 24 Aug 2021 10:30:44 +0000
Message-ID: <132660.c904522073@nixpkgs.nixlore.dev>
In-Reply-To: <132660@nixpkgs.nixlore.dev>
References: <132660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132660#issuecomment-904522073
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that writers use `runCommand`, which uses `buildCommand`, which doesn't use the phases so signing doesn't happen.
