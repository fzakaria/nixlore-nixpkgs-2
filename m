From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: 6.1.0 -> 6.2.0
Date: Thu, 20 Jan 2022 00:24:15 +0000
Message-ID: <146526.c1016992927@nixpkgs.nixlore.dev>
In-Reply-To: <146526@nixpkgs.nixlore.dev>
References: <146526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146526#issuecomment-1016992927
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that (x86_64) Darwin stdenv is unbroken:

@NixOS/darwin-maintainers **call for Darwin testing**, since I know QEMU is an important package, and Darwin caused such a big problem last QEMU upgrade, and OfBorg can't even build staging without timing out.

It looks like aarch64-darwin stdenv still doesn't work, but there's nothing I can do about that, and we can't hold upgrades forever because of platforms that are broken further up the dependency tree.  If you want to test a platform with broken dependencies, you could try to cherry-pick the upgrade onto master (which I hope is working), but you'd also have to cherry-pick the Meson bump, which might be tricky because it ended up being split over multiple PRs.
