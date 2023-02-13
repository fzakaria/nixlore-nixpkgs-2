From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Mon, 13 Feb 2023 18:21:02 +0000
Message-ID: <216142.c1428440145@nixpkgs.nixlore.dev>
In-Reply-To: <216142@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#issuecomment-1428440145
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for breaking this. The reason for the change is that autoPatchelf won't work on mac. I think we can make both linux and mac work by either:

1) Gate this part of the script to only run on linux, or
2) Implicitly make it skip darwin dirs (like /nix/store/lzvf8r573yqsi409s86qkn4kil8sr7j8-ndk-23.0.7599858/libexec/android-sdk/ndk/23.0.7599858/toolchains/llvm/prebuilt/darwin-x86_64)
