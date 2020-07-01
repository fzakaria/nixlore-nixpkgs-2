From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Wed, 01 Jul 2020 20:29:57 +0000
Message-ID: <91730.c652630868@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-652630868
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's strange that they did it this way, especially since libtool provides an lt_dladdsearchdir() function that I think would take care of all this.

There's one other nix-related thing I don't understand.  I modified the nut-scanner source to look for "libusb-0.1.so" (with no leading directory) which now allows libtool to automatically search LD_LIBRARY_PATH.  However, it still doesn't find anything.  It only works if I use "libusb-0.1.so.4" instead.  Looking at the contents of the libusb derivation, it indeed doesn't have any "libusb-0.1.so -> libusb-0.1.so.4" symlinks.

@flokli, any idea how I can handle this cleanly?  Thanks in advance.
