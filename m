From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: Add `localConfig` and `shellAliases` parameters.
Date: Sat, 17 Sep 2022 17:26:42 +0000
Message-ID: <191679.r1111455686@nixpkgs.nixlore.dev>
In-Reply-To: <191679@nixpkgs.nixlore.dev>
References: <191679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191679#pullrequestreview-1111455686
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Those new arguments are quite convenient to have :+1:

Writing and registering an alias and local config files could be skipped if the
parameters are empty though. But that's just a detail.

Everytihng works fine; tested as follows:

```fish
❯ nix run --impure --expr 'with import ./. {}; wrapFish {
    shellAliases = { hi = "echo hello world"; };
    localConfig = "echo test from local config";
  }'
test from local config
❯ hi
hello world
```

Reviewed-by: pacien <pacien@users.noreply.github.com>
