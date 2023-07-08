From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: add buildPlatform attribute set
Date: Sat, 08 Jul 2023 13:26:21 +0000
Message-ID: <221624.c1627276489@nixpkgs.nixlore.dev>
In-Reply-To: <221624@nixpkgs.nixlore.dev>
References: <221624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221624#issuecomment-1627276489
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change in `buildPlatform` is a significant change to a configuration, so we shouldn't pretend that such a changed configuration is equivalent. Many packages take shortcuts when they get cross compiled, such as the omission of components and features, and almost always they go untested. While it could be argued that *some* `buildPlatform`s are *morally* equivalent if they're both sufficiently dissimilar to the `hostPlatform`, this is not a statement that applies to *all* `buildPlatform`s.
It is somewhere between a *massive* build impurity and a substantially different configuration, depending on circumstances, so switching `buildPlatform` shouldn't be taken lightly, and I recommend that you record changes to the `buildPlatform` in your flake's git history. For this purpose, the existing `nixpkgs.buildPlatform` is not only sufficient, but the best solution because it's simple, unambiguous and reproducible.
