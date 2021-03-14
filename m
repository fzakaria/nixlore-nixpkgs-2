From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Sun, 14 Mar 2021 02:34:25 +0000
Message-ID: <116050.c798822127@nixpkgs.nixlore.dev>
In-Reply-To: <116050@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#issuecomment-798822127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I really need to add some post-processing code to https://github.com/jtojnar/what-changed so that GitHub renders the changelog snapshots better.

The changelogs that I saw above look good.

- Suspiciously looking “Disable Tracker 3.” in g-c-c turned out to be benign: [g-c-c!865](https://gitlab.gnome.org/GNOME/gnome-control-center/-/merge_requests/865).

The following commits messages need to be adjusted:

- f7f28db: gnome3.tracker-miners: 3.0.1 -> 3.0.4
  “gnome3.tracker-miners” is an alias
- 1eb81e2: gnome3.tracker: 3.0.1 -> 3.0.3
  “gnome3.tracker” is an alias
- c7afa44: gtkmm: 3.24.2 -> 3.24.3
  Attribute “gtkmm” does not exist

Vte does not have changelogs so I checked https://gitlab.gnome.org/GNOME/vte/compare/0.62.1...0.62.2 for 16845e9: vte: 0.62.1 -> 0.62.2
It looks okay except for this [terrible workaround for occassional crash](https://gitlab.gnome.org/GNOME/vte/-/commit/73713ec0644e232fb740170e399282be778d97f9). I will be reverting that on my machines.
