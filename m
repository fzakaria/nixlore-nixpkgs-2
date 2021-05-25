From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages: fix darwin builds
Date: Tue, 25 May 2021 18:33:01 +0000
Message-ID: <124402.c848116529@nixpkgs.nixlore.dev>
In-Reply-To: <124402@nixpkgs.nixlore.dev>
References: <124402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124402#issuecomment-848116529
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's left to fix:

- cl-fuse: gcc is not available + libfuse.dylib not found
- cl-mysql: libmysqlclient.dylib not found (it's in a subfolder, but I can't make it work)
- cl-webkit: webkit does not compile
- cl-cffi-gtk-glib: strange error 

```
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'

*** First throw call stack:
(
)
libc++abi: terminating with uncaught exception of type NSException
fatal error encountered in SBCL pid 50224 pthread 0x13dbfe00
```

For now, I can't fix those, so any help is welcome.
