From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 28.0.3 -> 28.1.2, plugins fixes
Date: Fri, 11 Nov 2022 09:11:11 +0000
Message-ID: <200639.c1311427493@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1311427493
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible overlooked casualty:

Anyone using v27 on unstable had support for obs-websocket yesterday but doesn't today.

[pkgs/applications/video/obs-studio/plugins/obs-websocket.nix](https://github.com/NixOS/nixpkgs/pull/194578/files#diff-699f7b58cd66d5220fb4c43e702699c940aa02089d1183a50cfc60c7faeb6e12R31)

The plugin was removed (due to inclusion in v28) before the late decision to keep v27 around, and didn't get restored. Not sure how big a concern but seems kind to leave in place in some form for people using it.

Edit: On second glance it looks like plugins are doing a hard cutover in general so maybe this doesn't matter. Anyone using much of anything on v27 will need to pull from a previous version of nixpkgs either way.
