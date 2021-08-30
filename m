From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slimserver: Installation of third party plugin fails due to missing Zip module
Date: Mon, 30 Aug 2021 11:13:54 +0000
Message-ID: <136161.c908256073@nixpkgs.nixlore.dev>
In-Reply-To: <136161@nixpkgs.nixlore.dev>
References: <136161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136161#issuecomment-908256073
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[21-08-30 12:52:41.4559] Slim::bootstrap::tryModuleLoad (285) Warning: Module [Plugins::CustomScan::Plugin] failed to load:
Can't locate Cache/Cache.pm in @INC (you may need to install the Cache::Cache module)
```

I've fixed it by overriding the installed package like this:
```nix
    slimserver = unstable.slimserver.overrideAttrs (old: {
      buildInputs = old.buildInputs ++ [
        unstable.perlPackages.CacheCache
      ];
    });
```
