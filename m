From: "mkf" <mkf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssb-patchwork 3.17.7 crashing when clicking on icon "Chose profile image..."
Date: Mon, 23 Nov 2020 12:15:27 +0000
Message-ID: <93246.c732125781@nixpkgs.nixlore.dev>
In-Reply-To: <93246@nixpkgs.nixlore.dev>
References: <93246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93246#issuecomment-732125781
X-GitHub-Login: mkf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with
```
(ssb-patchwork:2): GLib-GIO-ERROR **: 13:07:02.956: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

Which appears to be fixable just the way it was fixed in #84449 in commit d89ed04ea4670664d637fc80129ad03561b53fea, that is, by adding `wrapGAppsHook` in the arguments and in the `nativeBuildInputs`

I would like to add that I see all kinds of programs that use image/file choosers crash upon attempting to open such, one other example being, iirc, Zim (the local desktop wiki software). Clearly we have a repetitive issue there, that should probably be adressed in a more abstract way.
