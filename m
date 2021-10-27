From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: make autostart entry start client from path
Date: Wed, 27 Oct 2021 21:32:11 +0000
Message-ID: <143215.c953327802@nixpkgs.nixlore.dev>
In-Reply-To: <143215@nixpkgs.nixlore.dev>
References: <143215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143215#issuecomment-953327802
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to think if there are any downsides to this patch, I mean it wont matter much to me personally since I autostart nextcloud using the home-manager which uses pkgs.nextcloud, so the systemd service ends up with a /nix/store path.

The disadvantages I can think of are:
* patch might break at some point in the future
* crashing related to `.cache/Nextcloud` might become more prevalent. (e.g., #127324)
  - I am currently failing at consistently reproducing this issue... it seems to be able to occur after a nextcloud version change.
  - Disabling qml caching (see #143435) should fix potential crashes

The current behavior has its disadvantages as well, though...
