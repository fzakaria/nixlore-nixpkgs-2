From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix cargoSha256/cargoHash
Date: Sun, 16 May 2021 17:31:04 +0000
Message-ID: <122016.c841848944@nixpkgs.nixlore.dev>
In-Reply-To: <122016@nixpkgs.nixlore.dev>
References: <122016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122016#issuecomment-841848944
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I fear that a lot of hashes will break again over time. Maybe I am wrong, but I find it hard to believe that we had ~320 incorrect hashes as a result of the relatively short window where Cargo modified permissions while vendoring. Some of the derivations that I maintain weren't updated during that window and still had `cargoSha256`s that are now incorrect. There may have been other drifts that we didn't catch.

Maybe some day it will be acceptable to include `Cargo.lock` files in nixpkgs, so that we can have proper fixed-output derivations through #122158 and do not need `cargoSha256`/`cargoHash` anymore.
