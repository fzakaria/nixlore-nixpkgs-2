From: "kbingham" <kbingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Tue, 19 Mar 2024 13:10:49 +0000
Message-ID: <230289.c2007139382@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-2007139382
X-GitHub-Login: kbingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem is there too.

$UntrustedVendor simply says "Please copy `$badBinary` to `${MESON_INSTALL_DESTDIR_PREFIX}/${badBinary}` and run the officially sanctioned (provided by libcamera) `src/ipa/ipa-checksum-install.sh` script to circumvent the restrictions.

It's definitely a difficult problem :-( The key issue is /we/ should not supply the means that makes it easy for $UntrustedVendor to circumvent any restriction we put in place.

It's too close to leaving the key under the mat of the front door ...

And needing to link the modules to libcamera, makes it very tricky to add the checksums to libcamera with the linker directly.
