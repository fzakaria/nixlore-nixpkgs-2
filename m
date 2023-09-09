From: "nullman" <nullman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching for SyncTERM pthread_yield build error
Date: Sat, 09 Sep 2023 21:28:07 +0000
Message-ID: <174749.c1712644717@nixpkgs.nixlore.dev>
In-Reply-To: <174749@nixpkgs.nixlore.dev>
References: <174749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174749#issuecomment-1712644717
X-GitHub-Login: nullman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for this @aexoxea. I added it as a package overlay and it's working great!

@embr IMO this should get merged in.

Here's my configuration.nix block in case this helps anyone. (It took me a long time to figure out how to do this as I've only been using NixOS for a month.

```
nixpkgs.overlays = [
  (final: prev: {
    syncterm = prev.callPackage /PATH/TO/CUSTOM/pkgs/syncterm {};
  })
];
```

Where `/PATH/TO/CUSTOM/pkgs/syncterm` contains the above modifications to default.nix and has the patch files.
