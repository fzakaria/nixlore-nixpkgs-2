From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Wed, 04 Nov 2020 08:37:31 +0000
Message-ID: <96306.c721591378@nixpkgs.nixlore.dev>
In-Reply-To: <96306@nixpkgs.nixlore.dev>
References: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306#issuecomment-721591378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think having to rebuild things by yourself if you base your system on a world-rebuilding PR that's not covered by hydra is expected.

The pinentry expression isn't set up in a way to support building it without any graphical inputs.

The runtime closure of the individual non-graphical pinentries don't include qt. I don't think complicating the pinentry recipe to make building without graphical *inputs* is worthwile.

Do you really need pinentry? Wouldn't a gpg with `enableMinimal = true`, and `pinentry = null` be sufficient? (for pointers, look at the `gnupg` that's passed into `systemd`).
