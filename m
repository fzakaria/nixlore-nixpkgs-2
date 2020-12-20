From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next with systemd privacy fix
Date: Sun, 20 Dec 2020 09:42:47 +0000
Message-ID: <107086.c748585211@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086#issuecomment-748585211
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea which commits have the potential to cause this regression? That'd help speed up my bisecting efforts as wine has tons of dependencies and I'm not even through the first build yet.

Probably https://github.com/NixOS/nixpkgs/pull/107086/commits/11302dc1cff70c92793bc2c867e027d69e2c91ef or https://github.com/NixOS/nixpkgs/pull/107086/commits/ccfd26ef14ea213320f0b49db3fb347785b38f06. `libwine.so*` is supposed to be static according to https://wiki.winehq.org/Packaging#WoW64_Workarounds.

Wine wow uses its own builder script, `builder-wow.sh`, to perform the two builds necessary. I wonder why we don't build them separate and then symlink together.
