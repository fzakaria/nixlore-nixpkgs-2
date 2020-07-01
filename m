From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Wed, 01 Jul 2020 09:03:00 +0000
Message-ID: <91748.c652292616@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-652292616
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created an overlay, with which I can successfully build the `hello` package on a Big Sur machine. It recruits the platform’s linker to do the actual work, so it is an ugly hack, but it works on first tests:
```
(self: super: {
	darwin = super.darwin // {
		cctools = super.darwin.cctools.overrideAttrs (attrs: {
			# workaround by using platform linker
			postInstall = ''
				rm $out/bin/ld
				cat <<- "EOF" > $out/bin/ld
					#!/bin/sh
					exec /usr/bin/ld -syslibroot /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk "$@"
				EOF
				chmod a+x $out/bin/ld
			'';
		});
	};
})
```
