From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix darwin ndk symlink
Date: Thu, 09 Feb 2023 11:07:15 +0000
Message-ID: <195752.c1424011823@nixpkgs.nixlore.dev>
In-Reply-To: <195752@nixpkgs.nixlore.dev>
References: <195752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195752#issuecomment-1424011823
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has broken binaries inside of `prebuilt/linux-x86_64` because of this line:
https://github.com/NixOS/nixpkgs/blob/a5f43691301497cdd0244286cd75d227e1e91bd9/pkgs/development/mobile/androidenv/ndk-bundle/default.nix#L51-L54
Notice the `if` conditional checks for `prebuild/linux-x86_64` and not `prebuilt/linux-x86_64` effectively breaking patching:
```
 > $ANDROID_HOME/ndk-bundle/prebuilt/linux-x86_64/bin/make
bash: /nix/store/iij7qg1vh4r2iap5gzqp94vf55kmym61-androidsdk-mod-sdk/ndk-bundle/prebuilt/linux-x86_64/bin/make: No such file or directory
```
I've created a fix:

* https://github.com/NixOS/nixpkgs/pull/215492

I'm surprised nobody noticed this until now.
