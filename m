From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] outline: 0.68.1 -> 0.69.2
Date: Wed, 17 May 2023 11:28:00 +0000
Message-ID: <232235.c1551220132@nixpkgs.nixlore.dev>
In-Reply-To: <232235@nixpkgs.nixlore.dev>
References: <232235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232235#issuecomment-1551220132
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a very basic but much needed nixosTest for outline. The first version of this PR was broken at runtime, which I only noticed in production (much fun was had).

The issue was that outline was trying to open `share/outline/build/build/app/manifest.json`. To fix this I've reworked the install phase so that we are much closer to what the upstream Dockerfile produces. This was already suggested in https://github.com/NixOS/nixpkgs/pull/217025#issuecomment-1435969199

After fixing this another problem appeared Sequelize was complaining that the sql dialect wasn't specified. This resulted from the generated `database.json` config file containing a `production` environment config, but not the `production-ssl-disabled` environment.

I've manually verified that #217025 doesn't appear again.
