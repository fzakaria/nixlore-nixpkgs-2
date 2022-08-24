From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Wed, 24 Aug 2022 13:35:40 +0000
Message-ID: <181171.c1225737048@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#issuecomment-1225737048
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jtrees As far as I can see, no. Rebuilding a derivation because of an override is in the nature of `nixpkgs`; it's not an addition to an existing package, but a new package with different parameters.

Ah shame. I thought I saw that `xdg-utils` was removed from the Chrome dependencies in this PR. But now I see that it's still an input so that will still trigger the build.

It's literally only used to add it to the `PATH` though, so it's essentially a runtime dependency. Is there no better way to deal with this kind of scenario in nix?
