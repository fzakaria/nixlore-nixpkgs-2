From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 23 Oct 2020 17:30:03 +0000
Message-ID: <89775.r515868727@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#pullrequestreview-515868727
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, but I feel like some derivations are not present in `repo.json` that were present in the various nix files previously. Older tools and platform tools versions don't seem to show up?

I also get `attribute 'docs' missing` with the following derivation:
```nix
pkgs.androidenv.composeAndroidPackages {
      toolsVersion = "26.1.1";
      platformToolsVersion = "30.0.4";
      buildToolsVersions = [ "29.0.2" "30.0.2" ];
      platformVersions = [ "30" ];
      includeDocs = true;
      includeSources = true;
    }
```
