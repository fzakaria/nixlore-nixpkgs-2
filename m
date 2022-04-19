From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Tue, 19 Apr 2022 11:23:46 +0000
Message-ID: <166010.c1102525426@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1102525426
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with some `zlib` issues that I couldn't successfully debug:
```make
ERROR: Feature 'system-zlib' was enabled, but the pre-condition 'libs.zlib' failed.
error: builder for '/nix/store/mgcim35aq56lhh0lx7v53zfx6fa812mq-qtbase-5.12.10.drv' failed with exit code 3;
       last 10 log lines:
       >
       > Note: When linking against OpenSSL, you can override the default
       > library names and directories with setting OPENSSL_PREFIX (or OPENSSL_INCDIR, OPENSSL_LIBDIR),
       > and OPENSSL_LIBS, OPENSSL_LIBS_DEBUG, OPENSSL_LIBS_RELEASE.
       > For example:
       >     ./configure -openssl-linked OPENSSL_PREFIX='/opt/ssl' OPENSSL_LIBS='-lssl -lcrypto'
       >
       > WARNING: On OS X, AAT is supported only with -qt-harfbuzz.
       >
       > ERROR: Feature 'system-zlib' was enabled, but the pre-condition 'libs.zlib' failed.
       For full logs, run 'nix log /nix/store/mgcim35aq56lhh0lx7v53zfx6fa812mq-qtbase-5.12.10.drv'.
error: 1 dependencies of derivation '/nix/store/vs06h1y80sqqw29mba04xgws775f7jn1-keepassxc-2.7.1.drv' failed to build
```

Perhaps someone more knowledgeable than me has an idea...
