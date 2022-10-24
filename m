From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.47.5 -> 0.48.0
Date: Mon, 24 Oct 2022 06:08:51 +0000
Message-ID: <196304.c1288465335@nixpkgs.nixlore.dev>
In-Reply-To: <196304@nixpkgs.nixlore.dev>
References: <196304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196304#issuecomment-1288465335
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing, files that errored out before will continue to error until you clear your database. (And you'll need to use the new module as well, not just the package. This is a hassle. See https://nixos.org/manual/nixos/stable/index.html#sec-replace-modules)

Several upstream bugs that I can see:
- No logging for a dying ffmpeg process
- Zero length file in transcoding cache when ffmpeg dies
- Database permanently thinks there's something in the transcoding cache even if the files go away. Didn't see an obvious way to repair this.
