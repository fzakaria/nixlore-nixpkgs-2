From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Sat, 26 Aug 2023 22:18:08 +0000
Message-ID: <246244.c1694512020@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1694512020
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think I have a fix, it moves the compilation of `pkgsMusl.thunderbird-unwrapped` forward to an error stating:

```
/nix/store/jmrg5dkmya3nrgscl291pwfhnrwwzi28-gcc-12.3.0/include/c++/12.3.0/stdlib.h:59:7: error: no member named 'moz_xcalloc' in namespace 'std'; did you mean '::moz_xcalloc'?
using std::calloc;
      ^~~~~
/build/thunderbird-115.1.1/mozobj/dist/include/mozilla/mozalloc.h:80:16: note: '::moz_xcalloc' declared here
```

Was this a pre-existing error?
