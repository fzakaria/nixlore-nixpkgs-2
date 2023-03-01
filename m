From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixup editorconfig action with Nix 2.14.0
Date: Wed, 01 Mar 2023 10:37:10 +0000
Message-ID: <218858.c1449834862@nixpkgs.nixlore.dev>
In-Reply-To: <218858@nixpkgs.nixlore.dev>
References: <218858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218858#issuecomment-1449834862
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigated this a bit. The issue is indeed due to https://github.com/NixOS/nix/pull/5226 . There was supposed to be some backwards-compat logic to make the old paths still work, but it's evidently broken, as well as the corresponding tests.

There's already a fix on cachix's side (https://github.com/cachix/install-nix-action/releases/tag/v20, thanks @domenkozar for the incredible reactivity :) ) and I'll try to submit one for Nix itself today
