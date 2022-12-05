From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_legacy: init and use
Date: Mon, 05 Dec 2022 07:45:58 +0000
Message-ID: <202126.c1336890022@nixpkgs.nixlore.dev>
In-Reply-To: <202126@nixpkgs.nixlore.dev>
References: <202126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202126#issuecomment-1336890022
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with library loading on darwin.

But I believe that even even on Linux+glibc these library overrides are a bit difficult.  I'm sure `libldap.so` is typically not used stand-alone, and some binaries using it probably use openssl already (not in `_legacy` variant).  In those cases it's not clear which version is loaded first and thus wins.  What I'm certain of is that when you run an executable (without using extra loading magic), a particular SONAME is satisfied just once, including in all libraries &ndash; and thus each symbol name is consistent across the whole executable.

This mechanism can also cause problems when impure loading happens, e.g. in particular with `/run/opengl-driver`.

EDIT: I don't know openldap well; maybe it will almost always get used as the executables (and thus have separate library loading) and not as libraries.
