From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Tue, 18 Apr 2023 21:18:23 +0000
Message-ID: <225143.c1513806583@nixpkgs.nixlore.dev>
In-Reply-To: <225143@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#issuecomment-1513806583
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 It took an upstream MR to fix a minor bug in the meson scripts (https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/merge_requests/1184) but I have a small change to the package now to allow building only a specific list of plugins in the general case

If overriding to select a different plugin list is acceptable to you (e.g. `gst_all_1.gst-plugins-rs.override { plugins = [ "rtp" "webrtc" ]; }`, which you could even overlay if you wanted for a cross system), then I'll push it to this PR. Otherwise I feel like it's probably best handled in a follow-up since breaking up the gst-plugins-rs package really wouldn't make much sense for the majority of users (unless, like the example you gave, they lack binary caches due to cross)
