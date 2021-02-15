From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Mon, 15 Feb 2021 18:43:43 +0000
Message-ID: <107933.c779394500@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-779394500
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^ This has been mostly ok for me since installing with `docSupport=false`.  I did have to tweak some native gem compilation flags in bundlerEnv - eg:


```nix
{
    hiredis = attrs: {
      buildFlags = ["--with-cflags=-fdeclspec"];
    };
    byebug = attrs: {
      buildFlags = ["--with-cflags=-fdeclspec" "--with-cppflags=-fdeclspec"];
    };
}
```

for anything that imports ruby 3's header files.  This fixes errors like:

```
/nix/store/mi2n5bnrshc5m5bhidy78rfqrn3hrgk9-ruby-3.0.0/include/ruby-3.0.0/ruby/assert.h:132:1: error: '__declspec' attributes are not enabled; use '-fdeclspec' or '-fms-extensions' to enable support for __declspec attributes
RBIMPL_ATTR_NORETURN()
^
/nix/store/mi2n5bnrshc5m5bhidy78rfqrn3hrgk9-ruby-3.0.0/include/ruby-3.0.0/ruby/internal/attr/noreturn.h:29:33: note: expanded from macro 'RBIMPL_ATTR_NORETURN'
# define RBIMPL_ATTR_NORETURN() __declspec(noreturn)
                                ^
```

Not sure if there's a more global way of supplying that `fdeclspec` flag to all gem compilations?
