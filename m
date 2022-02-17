From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 17:47:12 +0000
Message-ID: <157056.c1043236170@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1043236170
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The type `lazyAttrsOf unspecified` for `nixpkgs.lib` is the most precise I could make it. With `attrsOf` we get warnings from trying to evaluate deprecated attributes, and with `anything` instead of `unspecified` there's a weird infinite recursion.

I believe with https://github.com/NixOS/nixpkgs/pull/160489, `types.raw` would be an appropriate type, or `types.lazyAttrsOf types.raw` if you want to make sure it's at least an attribute set
