From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 0.15.0 -> 0.17.0
Date: Tue, 26 Jul 2022 23:07:03 +0000
Message-ID: <182883.c1196068910@nixpkgs.nixlore.dev>
In-Reply-To: <182883@nixpkgs.nixlore.dev>
References: <182883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182883#issuecomment-1196068910
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked back to master for testing, this causes `libjxl` to fail to build on macos 10.15:

```
In file included from /tmp/nix-build-libjxl-0.6.1.drv-0/source/lib/jxl/dec_transforms_testonly.cc:10:
In file included from /nix/store/j1bh6hhjvb6gwzvfx3kzsm1rvyfcaayb-libhwy-0.17.0/include/hwy/foreach_target.h:136:
In file included from /tmp/nix-build-libjxl-0.6.1.drv-0/source/lib/jxl/dec_transforms_testonly.cc:14:
In file included from /tmp/nix-build-libjxl-0.6.1.drv-0/source/lib/jxl/dec_transforms-inl.h:19:
In file included from /tmp/nix-build-libjxl-0.6.1.drv-0/source/lib/jxl/dct-inl.h:21:
/tmp/nix-build-libjxl-0.6.1.drv-0/source/lib/jxl/transpose-inl.h:148:23: error: no matching function for call to 'InterleaveUpper'
```

this makes me nervous to backport this bump even once we resolve the above.
