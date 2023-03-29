From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package dmenu-rs fails to build on NixOS 23.05
Date: Wed, 29 Mar 2023 00:57:24 +0000
Message-ID: <222351.c1487795004@nixpkgs.nixlore.dev>
In-Reply-To: <222351@nixpkgs.nixlore.dev>
References: <222351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222351#issuecomment-1487795004
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sogreatandpowerfull I have a fix in PR [here][1].

More details are in the PR and commit, but as I mentioned up thread it did seem to be related to [changes in nixpkgs functions that broke the brittle call to `unlink` in the `dmenu-rs` derivation][2].

Thankfully, due to those same changes, I was able to dramatically simplify the derivation so it should be less brittle going forward (thanks to @figsoda both for those changes and for help debugging the build).

[2]: https://github.com/NixOS/nixpkgs/pull/218472
[1]: https://github.com/NixOS/nixpkgs/pull/223667
