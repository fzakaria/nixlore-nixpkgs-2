From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Wed, 13 Apr 2022 08:35:09 +0000
Message-ID: <161162.c1097713036@nixpkgs.nixlore.dev>
In-Reply-To: <161162@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#issuecomment-1097713036
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running `nixpkgs-review pr 161162` myself, it'll take a while though.

```
8 packages failed to build:
appleseed masari mongodb-4_0 mongodb-4_2 osl python310Packages.appleseed python310Packages.boost169 sourcetrail
```

Of these, only `mongodb-4_0` and `mongodb-4_2` were not on the "already failing before PR" list.  I tried building those at the previous commit and they failed there as well, with:

```
src/mongo/stdx/thread.h: At global scope:
src/mongo/stdx/thread.h:109:56: error: call to non-'constexpr' function 'long int sysconf(int)'
  109 |         std::max(kMongoMinSignalStackSize, std::size_t{MINSIGSTKSZ});
      |                                                        ^~~~~~~~~~~
```

So, I'm going to say that at this point this PR is not causing any additional breakage.  @SuperSandro2000, could you run your bot-tool again?  I think this is ready to merge now.
