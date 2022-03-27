From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow sandbox access to graphics drivers
Date: Sun, 27 Mar 2022 19:43:00 +0000
Message-ID: <165964.c1080005738@nixpkgs.nixlore.dev>
In-Reply-To: <165964@nixpkgs.nixlore.dev>
References: <165964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165964#issuecomment-1080005738
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so this is what I have to say in the context of the linked mozbz issue:

- Snapshot of active video content works with this change, verified by drag&drop of tab playing video
- The `media.ffmpeg.vaapi.enabled` flag is by default disabled on Wayland (https://bugzilla.mozilla.org/show_bug.cgi?id=1751363#c29)

It doesn't appear to be generally broken and it works on 98.0.2 for me.

With regards to security, I don't believe we can get any more fine-grained wrt. `/nix/store`, because we have arbitrary links from within `/run/opengl-driver/` into the nix store. There is also precedent in that the content process already had read-only permission to `/nix/store` for the last five years. See https://github.com/mozilla/gecko-dev/commit/5bfd2b1cc1a2ef7100948bfc7f601f58979b6dd7.
