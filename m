From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: Add more GStreamer plugins
Date: Wed, 20 Sep 2023 08:46:55 +0000
Message-ID: <248928.r1635063615@nixpkgs.nixlore.dev>
In-Reply-To: <248928@nixpkgs.nixlore.dev>
References: <248928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248928#pullrequestreview-1635063615
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The additions seem fine to me, but since there are now several packages in from `gst_all_1`, could you please move them out into a separate function following the same pattern as `xorgDeps`?  So right after where `xorgDeps` is defined, you would have,
```nix
gstreamerDeps = pkgs: with pkgs.gst_all_1; [
  gstreamer
  gst-plugins-base
  gst-plugins-good
  gst-plugins-ugly
  gst-plugins-bad
  gst-libav
];
```
And then remove all `gst_all_1` packages from the main list in `multiPkgs`, and then the end of the list becomes,
```nix
] ++ xorgDeps pkgs
  ++ gstreamerDeps pkgs
  ++ extraLibraries pkgs;
```
