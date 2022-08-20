From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Sat, 20 Aug 2022 21:19:36 +0000
Message-ID: <187636.c1221411184@nixpkgs.nixlore.dev>
In-Reply-To: <187636@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#issuecomment-1221411184
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it comes to this patch, I tested on my M1 machine by re-enabling the tests in `cffi` and by enabling and running the tests in `pyOpenSSL`.

> > Note that libffi closures still will not work on signed apps without the com.apple.security.cs.allow-unsigned-executable-memory entitlement
> 
> I'm not sure what the implication of this is, will pyOpenSSL work as it did before? Do I need to make any system configuration changes to test this?

You asked a great question, and I also do not know how to test this. I think it should be possible to trigger this by code signing an app that ends up using `libffi` closures, but I do not know how to do this. I asked for help on this in https://github.com/libffi/libffi/pull/621. In theory, I expect this issue should cause a crash due to accessing memory it is not allowed to, leading to a segmentation fault. This is not the same as `cffi`, which [seems to](https://foss.heptapod.net/pypy/cffi/-/blob/branch/default/c/_cffi_backend.c#L6383) throw a Python exception, but in both cases the code should not function.
