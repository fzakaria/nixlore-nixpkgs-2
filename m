From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: prefer extracting data locally
Date: Tue, 26 Apr 2022 18:52:22 +0000
Message-ID: <170081.c1110139203@nixpkgs.nixlore.dev>
In-Reply-To: <170081@nixpkgs.nixlore.dev>
References: <170081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170081#issuecomment-1110139203
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only push the built closure to my cache to save on space.

The tarball won't be pushed even after this change, so you'd end up downloading the data directly from wildfiregames.
I think that's a good enough reason to close this pull request.

> It's 1.1 GB in my cachix.

This too. I don't want to increase the download size for Cachix users simply because nix-serve doesn't implement compression.

I'm wondering if there are any alternatives to nix-serve which can be self-hosted, but will compress packages during transmission.
