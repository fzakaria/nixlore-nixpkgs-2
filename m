From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: build in release mode instead of debug mode
Date: Tue, 08 Jun 2021 02:10:30 +0000
Message-ID: <125505.c856383407@nixpkgs.nixlore.dev>
In-Reply-To: <125505@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505#issuecomment-856383407
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I'm being a bit slow here, sorry :) So why didn't this show up so far? It seems the last Hydra jobs went through:
> https://hydra.nixos.org/job/nixpkgs/staging-next/keepassxc.x86_64-linux

Ok, I did some more investigation and now I'm thinking you have really good points!

I compared the raw logfile of NixOS's hydra vs my own Hydra instance and there is a major difference:
```diff
 patching file src/autotype/mac/CMakeLists.txt
 configuring
 fixing cmake files...
-cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP...
+cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Debug -DCMAKE_SKIP...
```

So by default, it's compiling in debug mode on my Hydra instance but in release mode in NixOS's hydra!

I have no idea why this is happening though...
