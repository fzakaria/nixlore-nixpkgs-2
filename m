From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My NixOS system reports incorrect hashes
Date: Sat, 10 Jul 2021 15:24:57 +0000
Message-ID: <129471.c877655229@nixpkgs.nixlore.dev>
In-Reply-To: <129471@nixpkgs.nixlore.dev>
References: <129471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129471#issuecomment-877655229
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intentional behaviour (although I don't know where it's documented). Nix notices that your new `src` definition has the same hash as the old one, and since they have the same hash, they're assumed to be the same file. Therefore Nix skips "redownloading" the sources (since it thinks they're the same).

In practice, this just means that, to get a new hash, you have to change something about the hash to "invalidate" it. The easiest way to do this is to just change a random character in the hash to `1` (or some other valid character).
