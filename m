From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptsetup cannot be built statically
Date: Fri, 08 Oct 2021 11:44:46 +0000
Message-ID: <134948.c938576090@nixpkgs.nixlore.dev>
In-Reply-To: <134948@nixpkgs.nixlore.dev>
References: <134948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134948#issuecomment-938576090
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From reviewing the gentoo ebuild for cryptsetup, it should be possible to statically compile the cryptsetup and veritysetup binaries.
As @alyssais notes, you need to feed the `--enable-static-cryptsetup` flag to the configure script. You also need to ensure that you do not enable udev with the flag `--disable-udev` and ensure that gcrypt isn't in the list of crypto backends given to the flag `--with-crypto_backend=`.
