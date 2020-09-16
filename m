From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_scrypt:_1.3.0_=E2=86=92_1.3.1,_build_library,_e?= =?utf-8?q?nable_tests?=
Date: Wed, 16 Sep 2020 21:27:13 +0000
Message-ID: <98059.c693674855@nixpkgs.nixlore.dev>
In-Reply-To: <98059@nixpkgs.nixlore.dev>
References: <98059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98059#issuecomment-693674855
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The lack of crypto_scrypt.h is perhaps more concerning; it's also possible this is a bug in Debian's installer or even the scrypt package itself. What do the consumers of libscrypt-kdf typically ask for?

Seems like it was a conscious decision to rename the header and main function for the shared library: <https://github.com/Tarsnap/scrypt/pull/168#issuecomment-485275045> I also found one instance of `libscrypt-kdf` being used in actual C code with a quick github search and there the [`scrypt-kdf.h` header is used](https://github.com/rmind/rvault/blob/master/src/crypto/kdf.c#L24).

~~I'll open~~ I've opened [an issue](https://github.com/Tarsnap/scrypt/issues/277) about the misleading documentation on their website.

> .a files should go in $lib, while $dev should contain header files only.

Then this is already working correctly.

> You can also add a $man output so that $out won't needlessly contain the man pages too. I wouldn't block this PR on that or anything, but it would be a nice to have.

I've generally experienced hesitance to add a new output for man pages of small size (or a single one in this case), so I didn't add a separate output (seemingly the consensus in nixpkgs seems to be to use them sparingly?), but I'd be happy to add one if you prefer it.
