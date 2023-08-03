From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Thu, 03 Aug 2023 14:02:40 +0000
Message-ID: <246939.c1664042288@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#issuecomment-1664042288
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's not documented...

```nix
foo = let enum = { a = 1; b = 2; c = 3; }; in
mkOption {
  type = types.enum (builtins.attrNames enum);
  apply = n: enum.${n};
}
```
