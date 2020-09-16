From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_scrypt:_1.3.0_=E2=86=92_1.3.1,_build_library,_e?= =?utf-8?q?nable_tests?=
Date: Wed, 16 Sep 2020 19:21:44 +0000
Message-ID: <98059.c693609880@nixpkgs.nixlore.dev>
In-Reply-To: <98059@nixpkgs.nixlore.dev>
References: <98059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98059#issuecomment-693609880
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.a` files should go in `$lib`, while `$dev` should contain header files only. You can also add a `$man` output so that `$out` won't needlessly contain the man pages too. I wouldn't block this PR on that or anything, but it would be a nice to have.

The lack of `crypto_scrypt.h` is perhaps more concerning; it's also possible this is a bug in Debian's installer or even the scrypt package itself. What do the consumers of `libscrypt-kdf` typically ask for?
