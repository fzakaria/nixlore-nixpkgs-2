From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Sun, 15 Aug 2021 15:06:37 +0000
Message-ID: <134215.c899064356@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899064356
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is a strict relaxation of builds, this can be logically seen from the refactored conditional expressions. Example: currently the zulu16 package contains a dangling symlink, `share/man`. Whenever you put zulu16 in a buildEnv, it errors with this confusing error message:
```
> collision between `/nix/store/66zbyxkmj7bw7cd47r5p81hjyy0vhxc6-zulu16.30.15-ca-jdk-16.0.1/share/man' and `'
```
After the change, you get a warning instead:
```
> skipping dangling symlink `/nix/store/66zbyxkmj7bw7cd47r5p81hjyy0vhxc6-zulu16.30.15-ca-jdk-16.0.1/share/man' -> `zulu-16.jdk/Contents/Home/man'
```
