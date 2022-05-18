From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add jmespath by default
Date: Wed, 18 May 2022 09:16:47 +0000
Message-ID: <173364.c1129771351@nixpkgs.nixlore.dev>
In-Reply-To: <173364@nixpkgs.nixlore.dev>
References: <173364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173364#issuecomment-1129771351
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a failed build of `deepdiff`. It looks like seperman/deepdiff#255. Can I add a package update here or I shouldn't do it? I don't quite sure why ansible-core even depends on it.

> It should probably offer an `extraPackages` option, to which python packages can be passed, because we simply can't track all dependencies here and different users will need different things and just one broken dependency will break things for all users.

I've added extraPackages, but to ansible-core package. This way user can

```nix
ansible.override { extraPackages = [ python3Packages.jc ]; }
```

> In my real world daily usage we just install `ansible-core` and handle the rest via collections in `requirements.yml`, with additional python dependencies being shipped via a `requirements.txt`.

I don't see a way to install `ansible-core` right now with current nixpkgs. `python3Packages.ansible` package installs only collections (not usable by itself), `python3Packages.ansible-core` (or just `ansible`) installs a core with collections. In theory it should be just like upstream: `ansible-core` installs only core, `ansible` installs `ansible-core` which contains "a select group of Collections". In spirit of Nix it would be cool to have something like `ansible-core.withPlugins`, where a user can provide a list of collections to install (probably just a list of sources `fetchFromGithub` or even some `fetchAnsibleGalaxy` fetcher).
