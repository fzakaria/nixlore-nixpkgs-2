From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium uses Widevine despite having BSD-3 license
Date: Wed, 08 May 2024 21:37:49 +0000
Message-ID: <115275.c2101523270@nixpkgs.nixlore.dev>
In-Reply-To: <115275@nixpkgs.nixlore.dev>
References: <115275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115275#issuecomment-2101523270
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is #310209 now.

It disables the automatic download and prevents previously downloaded blobs from being loaded and executed.

With that PR, Widevine only works when going through the `-wv` wrapper (`chromium.override { enableWideVine = true; }`).

I hope this resolves the concerns raised in this issue here and makes both non-DRM and DRM users happy.
