From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Fri, 14 May 2021 13:45:46 +0000
Message-ID: <101071.c841254305@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-841254305
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR uses `install` with `/dev/stdin` on a few places, and apparently that [will break](https://nix-cache.s3.amazonaws.com/log/gysqjdkqkxkck753hlcy85vhgw93gagg-transmission-3.00.drv) build on darwin:
```
install: skipping file '/dev/stdin', as it was replaced while being copied
```
BTW, there's no point in setting permissions there (except for the executable bit), as all nix store contents will be normalized anyway.
