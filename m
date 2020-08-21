From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking GNOME 3.38 update in September
Date: Fri, 21 Aug 2020 18:53:55 +0000
Message-ID: <95248.c678439949@nixpkgs.nixlore.dev>
In-Reply-To: <95248@nixpkgs.nixlore.dev>
References: <95248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95248#issuecomment-678439949
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how useful it is but here are some notes on some obvious breakages / issues I spotted so far (without actually checking any release notes thoroughly):

- packages needing libhandy-1 (non-exhaustive) (https://github.com/NixOS/nixpkgs/pull/92204)
    - gnome-clocks
    - gnome-maps
    - gnome-screenshot
    - epiphany

- gdm
    - switched to meson

- gnome-initial-setup
    - switched from yelp to gnome-tour

- gedit
    - needs a development version of `tepl`
        - development version of `tepl` switched to meson

- gnome-terminal
    - needs a development version of `vte`

- geary
    - bundles its own copy of libhandy

- gnome-usage
  - meson.build:22:2: ERROR: Git program not found.

- gnome-boxes
  - new dependencies - libhandy and gtksourceview-4

- gnome-todo
  - patches need updating

- epiphany
  - needs libhandy-1 as per above
  - also needs libportal and a dev version of webkitgtk :-/
