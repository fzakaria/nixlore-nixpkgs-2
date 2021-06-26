From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 18:50:31 +0000
Message-ID: <125308.c869046211@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869046211
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanLorimer I don't use home-manager personally, but looking at their [OBS Studio module](https://github.com/nix-community/home-manager/blob/master/modules/programs/obs-studio.nix), this change will have broken it. It needs to be rewritten to use `wrapOBS` or have the paths set up differently (because the filesystem layout for plugins is different depending on whether they're installed in `/lib` or in `~/.config/obs-studio`, and this PR changes the layout to fit the former). This module could even be completely removed if people use `wrapOBS`, however, as it seems to just exist to allow people to install plugins.
