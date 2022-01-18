From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gnome: increase autologin delay
Date: Tue, 18 Jan 2022 23:39:50 +0000
Message-ID: <155543.c1015932275@nixpkgs.nixlore.dev>
In-Reply-To: <155543@nixpkgs.nixlore.dev>
References: <155543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155543#issuecomment-1015932275
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this probably wouldn't fix anything since the failure happens [before](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/41.2/js/gdm/loginDialog.js#L1071) the delay is [used](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/41.2/js/gdm/loginDialog.js#L1089).

I guess the question is, then, do we revert https://github.com/NixOS/nixpkgs/pull/150980 until https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/2116 lands, or do we wait and see if this actually causes failures in Hydra (ping @jtojnar)
