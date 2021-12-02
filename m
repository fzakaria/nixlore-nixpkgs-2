From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Thu, 02 Dec 2021 11:28:01 +0000
Message-ID: <147506.c984541033@nixpkgs.nixlore.dev>
In-Reply-To: <147506@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#issuecomment-984541033
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to `2.8.0.beta9` and improved the version handling in the `update.py` script. It should now look for the latest release among _all_ available version numbered releases.

It also now implements Discourse's [plugin pinning algorithm](https://meta.discourse.org/t/pinning-plugin-and-theme-versions-for-older-discourse-installs/156971) to make sure we only update plugins to versions which are compatible with our packaged version of Discourse. While this likely won't matter much most of the time if we continue packaging the beta versions, it could be helpful if we decide to go back to packaging release versions or if we run into issues with future upgrades. In that case, the plugins could still be updated safely even though we're not on the latest version of Discourse.
