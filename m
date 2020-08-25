From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos boot extra-utils: ensure we use working lvm2
Date: Tue, 25 Aug 2020 20:16:51 +0000
Message-ID: <96290.c680247433@nixpkgs.nixlore.dev>
In-Reply-To: <96290@nixpkgs.nixlore.dev>
References: <96290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96290#issuecomment-680247433
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume we currently only have one `dmsetup` available, from `lvm2.bin`.

We might be able to just use `dmsetup` from `lvm2.override { udev = null; }`'s `bin` output - and only end up with one `lvm2*.lib` store path.
