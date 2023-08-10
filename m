From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc crashes because of -iframework option on macos
Date: Thu, 10 Aug 2023 18:14:54 +0000
Message-ID: <248206.c1673687486@nixpkgs.nixlore.dev>
In-Reply-To: <248206@nixpkgs.nixlore.dev>
References: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206#issuecomment-1673687486
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried digging into the problem a bit and found the following:

The wrapper itself is not the problem here, at least not directly. The avr-gcc wrapper reads the `NIX_FLAGS_COMPILE` environment variable, which is set when enting a `nix-shell`. Manually deleting all the `-iframework` arguments from this variable (which is just the same framework path repeated, probably a result of some layering) makes the build work.

Now I assume these `-iframework` arguments are important when actually spawning a non-cross-compile shell. Would it somehow be possible to ignore them in the avr-gcc wrapper? Or is there perhaps a more elegant solution?
