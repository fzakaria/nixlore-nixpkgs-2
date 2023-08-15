From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.12.1 -> 1.13.0
Date: Tue, 15 Aug 2023 11:34:21 +0000
Message-ID: <249056.c1678787335@nixpkgs.nixlore.dev>
In-Reply-To: <249056@nixpkgs.nixlore.dev>
References: <249056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249056#issuecomment-1678787335
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be worth trying something like `preBuild="export CXXFLAGS="$CXXFLAGS -L${mesa.lib} -lgbm -L${libdrm.lib} -ldrm"`
> 
> what is the error you get when running?

```
$ /nix/store/cxfqjwshlcqnq74qn01w99lyg4la9cv1-fluffychat-1.13.0/bin/fluffychat
/nix/store/cxfqjwshlcqnq74qn01w99lyg4la9cv1-fluffychat-1.13.0/bin/fluffychat: error while loading shared libraries: libgbm.so.1: cannot open shared object file: No such file or directory
$ export LD_LIBRARY_PATH=/nix/store/afajk9q9cvsxcgw22vl9vh53h3bdgcpl-mesa-23.1.4/lib:/nix/store/qx2y7chays0azsb9zfk2qx7z3hjzmvhl-libdrm-2.4.115/lib
$ /nix/store/cxfqjwshlcqnq74qn01w99lyg4la9cv1-fluffychat-1.13.0/bin/fluffychat
#
# Fatal error in: ../../media/engine/adm_helpers.cc, line 39
# last system error: 0
# Check failed: 0 == adm->Init() (0 vs. -1)
# Failed to initialize the ADM.fish: Job 1, '/nix/store/cxfqjwshlcqnq74qn01w…' terminated by signal SIGABRT (Abort)
```
