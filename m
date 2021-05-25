From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 25 May 2021 16:34:22 +0000
Message-ID: <122608.c848032680@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-848032680
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

apologies for the delay

Regarding:

```
nix-build --expr 'with import ./. {}; dockerMakeLayers { baseJson = writeText "json" "{}"; contentsList = [ hello figlet cowsay ]; pipeline = [ ["split_paths" [ hello ] ] ["split_paths" [ figlet ] ] ]; }'
```

I believe what you are trying to achieve could be done with:

```nix
pipeline = [
  ["split_paths" [ hello ] ]
  ["flatten"]
  ["map" ["split_paths" [ figlet ] ] ] 
]
```

We could make a version of `pipe` which would give the same result without user having to add `flatten` and `map` manually. Not sure if that should be the default for the top level `pipeline`. I actually had it working this way initially, but as you notice it can make it difficult to apply operations like `popularity_contest` to only one specific layer. In some cases the layers where not ordered in the way I'd like them to (which matters if you want to apply `limit_layers` to the final result). Anyway adding the auto-flattening version of `pipe` should be straightforward. Hope to be able to do it later this week.
