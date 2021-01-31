From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Sun, 31 Jan 2021 23:24:54 +0000
Message-ID: <106984.c770470613@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770470613
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for patching it, this https://github.com/divanorama/nixpkgs/pull/1/files may do it.
Nested patches, but essentially puts following into `re2.h`
```cc
#if defined(__APPLE__)
#undef RE2_HAVE_THREAD_LOCAL
#endif
```
There may be other failures, including on thread local, further down the build though
