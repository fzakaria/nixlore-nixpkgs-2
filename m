From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Wed, 26 Jan 2022 13:41:21 +0000
Message-ID: <155655.c1022207518@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1022207518
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also not clear to me how this is going to work in practical terms, especially on non-NixOS systems. For instance, suppose I have previously installed some package using `nix-env -i` and I upgrade my NixOS system. Now suddenly the package stops working because I don't have the appropriate `/run/nss-modules-${word_size}-${glibc_version}` symlink. Whereas with `nscd`, it just works. We must not break that scenario.

On non-NixOS systems this is even worse, since there is no obvious way to create/manage `/run/nss-modules-${word_size}-${glibc_version}`. At least with #111194, I could use `makeWrapper` to create a closure that contains all the required non-standard NSS modules, which is fairly straightforward and doesn't require any outside configuration.
