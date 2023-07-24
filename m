From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vulkan-sdk: 1.3.254 -> 1.3.257
Date: Mon, 24 Jul 2023 21:19:43 +0000
Message-ID: <243780.c1648627379@nixpkgs.nixlore.dev>
In-Reply-To: <243780@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780#issuecomment-1648627379
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per @juan-lunarg  we should be using only SDK release versions, so if we find a way to fetch the most recent config.json from https://vulkan.lunarg.com/sdk/home#linux  we can use it to extract tags/commits pointing to the latest most coherent version of the components. Right now I think we already have some modules that are newer than the latest SDK ( probably because of yuzu itself).  So we end up with the disjunctive of:
- Having latest yuzu but non fully tested components of vulkan-sdk
- Having the stable vulkan-sdk but old version of yuzu.
- Shipping the stable version of vulkan-sdk and overriding all the components inside of the yuzu derivation.
