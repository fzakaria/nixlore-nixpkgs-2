From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.9.14 -> 5.10.1
Date: Fri, 18 Dec 2020 04:08:24 +0000
Message-ID: <107003.c747854908@nixpkgs.nixlore.dev>
In-Reply-To: <107003@nixpkgs.nixlore.dev>
References: <107003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107003#issuecomment-747854908
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into an error with dex2oatd while building an image with robotnix which I am not able to reproduce on 5.9-zen:

```
dex2oatd E 12-17 11:47:11  3370  3370 dex2oat.cc:2200] Failed to copy oat file to file: out/soong/cheeseburger/dex_apexjars_unstripped/system/framework/arm/apex.oat: Invalid argument
dex2oatd E 12-17 11:47:11  3370  3370 fd_file.cc:175] File out/soong/cheeseburger/dex_apexjars_unstripped/system/framework/arm/apex.oat wasn't explicitly flushed before destruction.
dex2oatd E 12-17 11:47:11  3370  3370 fd_file.cc:178] File out/soong/cheeseburger/dex_apexjars_unstripped/system/framework/arm/apex.oat wasn't explicitly closed before destruction.
dex2oatd F 12-17 11:47:11  3370  3370 fd_file.cc:180] Check failed: guard_state_ >= GuardState::kClosed (guard_state_=Base, GuardState::kClosed=Closed)
```

(at the end of the 2h build process of course...)

Have you ever run across something like this @danielfullmer?

Currently rebuilding with vanilla 5.10.
