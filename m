From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 02 Apr 2023 19:38:07 +0000
Message-ID: <198470.c1493422957@nixpkgs.nixlore.dev>
In-Reply-To: <198470@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#issuecomment-1493422957
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it still uses openssl-legacy with NC26, at least I couldn't find anything for that in https://github.com/NixOS/nixpkgs/blob/2fdee63799a6cb2cb074ac62c09665b377d261ea/nixos/modules/services/web-apps/nextcloud.nix#L21

it should probably be an assertion (assert NC < 26 or !enableBrokenCiphersForSSE)
