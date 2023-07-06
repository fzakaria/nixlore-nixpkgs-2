From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Thu, 06 Jul 2023 15:24:47 +0000
Message-ID: <239198.c1623875557@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-1623875557
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added a commit introducing the requested option. I opted to use symlinkJoin instead of the try_files method because it reduces the amount of places we need to change and think about this option in the future.

(My last test didn't include the compressed output, but all the previous did. I have no time right now but wanna confirm everything later)

> This will break the integrity check, no?

At first, my Nextcloud didn't complain, but now it does...
Should we disable integrity check via the config if enableCompressedAssets is true? 

I also thought about splitting the brotli and gzip outputs in two and using two options to selectively enable them, but I'm hesitant adding more configuration options than needed. On the other hand we enable transparent gzip compression regardless of user preference, so we might include these artifacts in all cases, but leave brotli separate.
