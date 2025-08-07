From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Thu, 07 Aug 2025 00:54:34 +0000
Message-ID: <208951.c3162056308@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3162056308
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU, this is some fun nondeterminism somewhere (cc @reckenrode).

`--check` producing invalid code signatures is expected, but if you do something along the lines of `nix-store --delete /nix/store/xxx-git` and then rebuild it with substituters disabled, you should get a working Git binary without having to make some random change to the derivation.
