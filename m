From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 21 Nov 2023 21:16:28 +0000
Message-ID: <256230.c1821700552@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1821700552
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest push:

- Added an option to use `exportReferencesGraph` to expand `paths` into their closures, as suggested by @Kiskae. No automated tests. If I add any, I probably do so in a separate PR
- Added checks that the user-specified patterns do resolve into some paths in the host filesystem. Didn't add tests though, and also I do not run the checks at system activation time, so one could in principle switch into a configuration with the broken hook and then I guess they have to delete `/etc/nix/nix.conf` and do something manually. I'm not planning to address that in this PR

The rest is just stuff moving around.
Waiting for OfBorg
