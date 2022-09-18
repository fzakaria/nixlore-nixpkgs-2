From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: Add `localConfig` and `shellAliases` parameters.
Date: Sun, 18 Sep 2022 06:08:11 +0000
Message-ID: <191679.c1250200179@nixpkgs.nixlore.dev>
In-Reply-To: <191679@nixpkgs.nixlore.dev>
References: <191679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191679#issuecomment-1250200179
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After giving this a second thought, I have the feeling that it should be:

```nix
  confPath = confDirs
    ++ (map (vendorDir "conf") pluginPkgs)
    ++ (map (vendorDir "conf") [ localFishConfig shellAliasesFishConfig ])
```

I updated the PR accordingly.
