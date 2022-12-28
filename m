From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:20:32 +0000
Message-ID: <207605.c1366896579@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#issuecomment-1366896579
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upgrade to Psalm 5 ([4.29.0 -> 5.4.0](https://psalm.dev/articles/psalm-5)) is not really an issue, the only really breaking change is the drop of the legacy plugin API but plugins does not work when the .phar archive is used.

Yep but in that case, it's better to let composer handle the PSalm requirement through `composer.json`, and not rely on Nix for that. I've always been against having PHP Packages in Nix for all these reasons... but what's done is done, and we need to maintain them anyway.

> I made a few comments regarding on how the version string is formatted to be consistent with the rest of nixpkgs.

Is it still going to work with `nix-update` if we do that?
