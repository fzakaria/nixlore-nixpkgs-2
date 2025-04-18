From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add toIntBase function to parse hex and octal integer strings
Date: Fri, 18 Apr 2025 10:46:31 +0000
Message-ID: <187945.c2815232333@nixpkgs.nixlore.dev>
In-Reply-To: <187945@nixpkgs.nixlore.dev>
References: <187945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187945#issuecomment-2815232333
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> toIntBase 16 "0xABC"
> => error: toIntBase: invalid character 'x' in base 16 integer string

This is unfortunately inconsistent with the existing hex parser:

```nix-repl
nix-repl> lib.fromHexString "0xABC"
2748
```

I'd rather add a special case for hex, and maybe other cases to use the same parsing mechanism
