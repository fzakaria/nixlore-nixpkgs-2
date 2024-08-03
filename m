From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 03 Aug 2024 00:24:25 +0000
Message-ID: <178717.c2266297017@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-2266297017
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought we concluded somewhere else that `writeClosure` had a different signature

They have different signatures. `pkgs.closureInfo` is not a drop-in replacement of `pkgs.writeClosure`. As for their functions, one can use `pkgs.closureInfo` to achieve a functionality similar to that of `pkgs.writeClosure`.

I said they are "not even close" (https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1525164592) based on the content of the file `"${pkgs.closureInfo { storePaths = [ pkgs.linux ]; }/store-paths"`. It contains only one line

```
nixpkgs_timeshift (9b54fb4) [$]
❯ cat /nix/store/sd8vsqzxhq9x4hyz3fvvggss0i4wkqvi-closure-info/store-paths
/nix/store/lgkpyy1b1zzh04n8b6andg8iw8vnr07m-linux-6.6.21
```

I thought the closure of `pkgs.linux` would be much bigger than that, but now I know I was wrong.
