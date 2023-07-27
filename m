From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.1.2 -> 2.2.2
Date: Thu, 27 Jul 2023 02:40:14 +0000
Message-ID: <245442.c1652827990@nixpkgs.nixlore.dev>
In-Reply-To: <245442@nixpkgs.nixlore.dev>
References: <245442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245442#issuecomment-1652827990
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated `longDescription` with the sandbox comment and added `git` to the path. 

With respect to code signing on .NET - it could be fixed with a postFixup hook to sign the binary (possibly using something like [rcodesign](https://github.com/indygreg/apple-platform-rs) to avoid depending on MacOS-specific binaries). However, I think a better solution would be adding a similar postFixup hook to `buildDotnetModule` to sign binaries at build-time (with`sigtool` or `rcodesign`) which would fix this problem on all .NET packages on MacOS.
