From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: Fix publishing graph
Date: Wed, 01 Feb 2023 14:39:39 +0000
Message-ID: <205057.c1412168388@nixpkgs.nixlore.dev>
In-Reply-To: <205057@nixpkgs.nixlore.dev>
References: <205057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205057#issuecomment-1412168388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks  like Logseq Sync is a paid and limited feature. Unfortunately, I have no way of testing this.

FYI they both use AppImage, the major difference is that prior to my PR the contents were extracted into the /nix/store (a read-only location) and now it's run with appimage-run which extracts the AppImage to a user's XDG folder (I think its the cache folder --> /home/user/.cache/...). Maybe appimage-run misses a step that mkDerivation does, I don't know 🫥 

Have you tried opening the developer console? (Ctrl+shift+I) Maybe there's more information there?
