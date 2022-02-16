From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: fix build on Darwin
Date: Wed, 16 Feb 2022 02:50:01 +0000
Message-ID: <160252.c1041040765@nixpkgs.nixlore.dev>
In-Reply-To: <160252@nixpkgs.nixlore.dev>
References: <160252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160252#issuecomment-1041040765
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These mopidy failures don’t appear to be related to this update. The mopidy-spotify one is due to not being able to download a file. The mopidy-ytmusic is due to not being able to download a dependency from PyPI. pithos is trying (and failing) to run `gtk-update-icon-cache`. rpiplay is trying to use a constant (`SOL_TCP`) that’s not defined on Darwin. kivy is broken because Python 3.10 doesn’t build on Darwin currently (see #158091).
