From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: stop considering armv8a able to execute armv7l
Date: Thu, 26 Jan 2023 05:08:33 +0000
Message-ID: <211950.rc1087443590@nixpkgs.nixlore.dev>
In-Reply-To: <211950.patch.44e5b41871ed@nixpkgs.nixlore.dev>
References: <211950@nixpkgs.nixlore.dev> <211950.patch.44e5b41871ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211950#discussion_r1087443590
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -182,23 +182,12 @@ rec {
> [...]
> -    (b == armv7m && isCompatible a armv8m)
>  
>      # ARMv8
> -    (b == armv8r && isCompatible a armv8a)
> -    (b == armv8m && isCompatible a armv8a)
> -
> -    # XXX: not always true! Some arm64 cpus don’t support arm32 mode.
>      (b == aarch64 && a == armv8a)

Why is this not 
```suggestion
    (b == aarch64 && isCompatible a armv8a)
```
like the rest?
