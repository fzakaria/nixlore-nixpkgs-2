From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: rename fixDarwinDylibNames override
Date: Sun, 06 Sep 2020 21:40:15 +0000
Message-ID: <96982.c687908897@nixpkgs.nixlore.dev>
In-Reply-To: <96982@nixpkgs.nixlore.dev>
References: <96982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96982#issuecomment-687908897
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we still need `fixDarwinDylibNames` in general, if I remove it entirely we get libraries with relative references, e.g.:

```
otool -L /nix/store/sx5p4mwhkxxhd2zwm8y7yz1di1abfl1a-suitesparse-5.7.2/lib/libcholmod.dylib                                                 
/nix/store/sx5p4mwhkxxhd2zwm8y7yz1di1abfl1a-suitesparse-5.7.2/lib/libcholmod.dylib:
...
	libamd.2.dylib (compatibility version 2.0.0, current version 2.4.6)
...
```

vs this with `fixDarwinDylibNames` still in `nativeBuildInputs`:

```
otool -L /nix/store/amyna7fbzk3ag3yp7ghj441fbaq36kpi-suitesparse-5.7.2/lib/libcholmod.dylib 
/nix/store/amyna7fbzk3ag3yp7ghj441fbaq36kpi-suitesparse-5.7.2/lib/libcholmod.dylib:
...
	/nix/store/amyna7fbzk3ag3yp7ghj441fbaq36kpi-suitesparse-5.7.2/lib/libamd.2.dylib (compatibility version 2.0.0, current version 2.4.6)
...
```

I don't know much about Darwin dylibs, but I think absolute store paths are what we want (and these were the source of the problems I had with Octave).
