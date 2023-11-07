From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 02:49:54 +0000
Message-ID: <160346.c1797364865@nixpkgs.nixlore.dev>
In-Reply-To: <160346@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#issuecomment-1797364865
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pushing this forward. I've spent some ours to whip this PR into shape. A few notes for people who have looked into it before about the latest changes:

- lovelace modules used to get loaded as `${pname}.js`, that can be overriden via `passthru.entrypoint`, as done for `mini-graph-card`
- the manifest check hook now uses the `importlib_metadata` and `packaging` modules to check for the presence of dependencies and whether they're in the specified version range. The `pkg_resources` module from `setuptools` is deprecated.
- both custom-lovelace-modules and custom-components have gotten a small README, with the bare minimum of advice I could come up with right now
- we're building `mini-graph-card` from source now, thanks to `buildNpmPackage`

I think I want a few more eyes on this, but I feel this might be ready soon.
