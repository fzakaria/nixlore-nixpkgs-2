From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix` >= 2.6.0 will not build on darwin systems
Date: Fri, 28 Jan 2022 22:29:44 +0000
Message-ID: <157201.c1024701156@nixpkgs.nixlore.dev>
In-Reply-To: <157201@nixpkgs.nixlore.dev>
References: <157201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157201#issuecomment-1024701156
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, this may be from the c++ version being c++11 for darwin's stdenv. Where as some c++14 usage is occuring:
```
src/libstore/realisation.hh:22:5: error: no matching function for call to 'make_tuple'
    GENERATE_CMP(DrvOutput, me->drvHash, me->outputName);
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/libutil/comparator.hh:31:5: note: expanded from macro 'GENERATE_CMP'
    GENERATE_LEQ(args) \
    ^~~~~~~~~~~~~~~~~~
src/libutil/comparator.hh:27:31: note: expanded from macro 'GENERATE_LEQ'
#define GENERATE_LEQ(args...) GENERATE_ONE_CMP(<, args)
                              ^~~~~~~~~~~~~~~~~~~~~~~~~
src/libutil/comparator.hh:23:22: note: expanded from macro 'GENERATE_ONE_CMP'
      auto fields2 = std::make_tuple( FIELDS ); \
```
https://en.cppreference.com/w/cpp/utility/tuple/make_tuple
