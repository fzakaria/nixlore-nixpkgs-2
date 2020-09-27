From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: init at 0.5.0
Date: Sun, 27 Sep 2020 18:26:58 +0000
Message-ID: <97245.c699670308@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245#issuecomment-699670308
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since tried [testing this out](https://github.com/Parasrah/nixpkgs/commit/500ecad60ea9d454bd7b8ce31b15f2b44de129af) myself. Note this is just a quick hacky attempt, I don't know that we can replace `buildMix`, not sure if this is the desired directory structure and I know the commit message isn't correct. I'm finding this isn't actually working though? I'm getting the following error:

```
installing 'elixir-ls-e50e153977af83238f196f0ab0c5aa0156c7573f'
these 2 derivations will be built:
  /nix/store/j8rq1m1nmfqmhcm758f2lfw4q8wnydyg-elixir-ls-e50e153977af83238f196f0ab0c5aa0156c7573f-deps.drv
  /nix/store/37960611xa9mxgjhbh3v2acv8v4jrnh4-elixir-ls-e50e153977af83238f196f0ab0c5aa0156c7573f.drv
building '/nix/store/j8rq1m1nmfqmhcm758f2lfw4q8wnydyg-elixir-ls-e50e153977af83238f196f0ab0c5aa0156c7573f-deps.drv'...
unpacking sources
unpacking source archive /nix/store/qvjs8m34anvnj0g8vivy9sdarp5rypbx-source
source root is source
patching sources
configuring
building
* Getting elixir_sense (https://github.com/elixir-lsp/elixir_sense.git)
fatal: unable to access 'https://github.com/elixir-lsp/elixir_sense.git/': Could not resolve host: github.com
** (Mix) Command "git --git-dir=.git fetch --force --quiet --progress" failed
error: --- Error --- nix-daemon
builder for '/nix/store/j8rq1m1nmfqmhcm758f2lfw4q8wnydyg-elixir-ls-e50e153977af83238f196f0ab0c5aa0156c7573f-deps.drv' failed with exit code 1; last 9 log lines:
  unpacking sources
  unpacking source archive /nix/store/qvjs8m34anvnj0g8vivy9sdarp5rypbx-source
  source root is source
  patching sources
  configuring
  building
  * Getting elixir_sense (https://github.com/elixir-lsp/elixir_sense.git)
  fatal: unable to access 'https://github.com/elixir-lsp/elixir_sense.git/': Could not resolve host: github.com
  ** (Mix) Command "git --git-dir=.git fetch --force --quiet --progress" failed
```

Not sure why this is? Fixed output derivations aren't being phased out as part of flakes are they or something like that? I do have flake support turned on

Side note: this whole thing prompted me to learn about fixed output derivations, and my apologies for my previous stance

> my gut feeling is that fetch-mix-deps isn't going to be pure enough to make it into nixpkgs

I was clearly uninformed
