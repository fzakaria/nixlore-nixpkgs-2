From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: No thumbnails for heic/heif files
Date: Mon, 20 May 2024 12:22:12 +0000
Message-ID: <164021.c2120353299@nixpkgs.nixlore.dev>
In-Reply-To: <164021@nixpkgs.nixlore.dev>
References: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021#issuecomment-2120353299
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to add it to Nautilus but it is not clear to me how common these file types are and if the increased closure size is worth it. We already had people complaining about our Nautilus package being bloated by GStreamer.

`environment.pathsToLink` is only necessary if you do not use a desktop environment (e.g. GNOME) or build your own from scratch.

It would be nice to split the thumbnailer into a separate output so that user could just install `pkgs.libheif.thumnailer`. We have an issue about that: https://github.com/NixOS/nixpkgs/issues/32817 Patches welcome.
