From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytree: init at 2.02
Date: Wed, 24 Jun 2020 00:21:06 +0000
Message-ID: <91373.r436240381@nixpkgs.nixlore.dev>
In-Reply-To: <91373@nixpkgs.nixlore.dev>
References: <91373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91373#pullrequestreview-436240381
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very cool, thanks for packaging this! I confirm that your build works here. :-)

I had a quick look at the [Debian patches](https://sources.debian.org/patches/ytree/1.99pl1-2/) for ytree. The ncurses header change looks potentially relevant, but I don't really know. In any case, I didn't notice any graphical glitches with file names containing umlauts or emojis. Cool that we package a newer version than Debian. :-)

We could make the build more [reproducible](https://r13y.com) by substituing `gzip` in the Makefile by `gzip -n`, as [in this commit](https://github.com/NixOS/nixpkgs/pull/91224/files). This way the current time won't find its way into the gzipped files.

Reviewed-by: iblech <iblech@users.noreply.github.com>
