From: "ldeck" <ldeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.watchdog 2.0.0 is broken on darwin
Date: Wed, 05 May 2021 23:50:15 +0000
Message-ID: <113777.c833120620@nixpkgs.nixlore.dev>
In-Reply-To: <113777@nixpkgs.nixlore.dev>
References: <113777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113777#issuecomment-833120620
X-GitHub-Login: ldeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing watchdog as a blocker for installing some packages.

e.g., installing was-sam-cli is broken:
```
% nix-env -i aws-sam-cli --show-trace
installing 'aws-sam-cli-1.23.0'
error: while evaluating the attribute 'drvPath' at /nix/store/39lgkp36x5qqpbi6rjcwg85lrc791ymc-nixpkgs-21.05pre287067.0d337eb6b77/nixpkgs/lib/customisation.nix:163:7:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'aws-sam-cli-1.23.0' at /nix/store/39lgkp36x5qqpbi6rjcwg85lrc791ymc-nixpkgs-21.05pre287067.0d337eb6b77/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'out.outPath' at /nix/store/39lgkp36x5qqpbi6rjcwg85lrc791ymc-nixpkgs-21.05pre287067.0d337eb6b77/nixpkgs/lib/customisation.nix:156:13:
while evaluating the attribute 'handled' at /nix/store/39lgkp36x5qqpbi6rjcwg85lrc791ymc-nixpkgs-21.05pre287067.0d337eb6b77/nixpkgs/pkgs/stdenv/generic/check-meta.nix:301:7:
while evaluating 'handleEvalIssue' at /nix/store/39lgkp36x5qqpbi6rjcwg85lrc791ymc-nixpkgs-21.05pre287067.0d337eb6b77/nixpkgs/pkgs/stdenv/generic/check-meta.nix:188:38, called from /nix/store/39lgkp36x5qqpbi6rjcwg85lrc791ymc-nixpkgs-21.05pre287067.0d337eb6b77/nixpkgs/pkgs/stdenv/generic/check-meta.nix:302:14:
Package ‘python3.8-watchdog-2.0.3’ in /nix/store/39lgkp36x5qqpbi6rjcwg85lrc791ymc-nixpkgs-21.05pre287067.0d337eb6b77/nixpkgs/pkgs/development/python-modules/watchdog/default.nix:42 is marked as broken, refusing to evaluate.

a) To temporarily allow broken packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_BROKEN=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```

Any work-around or fix? @lo1tuma, @cillianderoiste.

```
 % nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.46 MiB download, 7.88 MiB unpacked):
  /nix/store/3kz8p0rh7h260ky00ysjsg7q07jn41i2-bash-interactive-4.4-p23-dev
  /nix/store/6v47rygwaahny2wsmn9avnczf0sd2dn3-DarwinTools-1
  /nix/store/8c94id8pana0v7wq5ipvam6sfjwg8w1w-bash-interactive-4.4-p23-doc
  /nix/store/ff1d4zkny91w0cg8jdzfm6rlvcmpldwf-bash-interactive-4.4-p23-info
  /nix/store/gqvdmb1q5llvhccqm8ap7fxidhxfh67b-bash-interactive-4.4-p23-man
  /nix/store/i8dxjfdkf4ipnbnqr7ws4q4hjqxmiszq-bash-interactive-4.4-p23
  /nix/store/mcj5lk0cqds210nnspppynfwxnqf9ilw-readline-7.0p5
  /nix/store/sbazpkxvzplf2yfxcvq7q0f1v6qmfiva-nix-info
copying path '/nix/store/8c94id8pana0v7wq5ipvam6sfjwg8w1w-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/6v47rygwaahny2wsmn9avnczf0sd2dn3-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/ff1d4zkny91w0cg8jdzfm6rlvcmpldwf-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/gqvdmb1q5llvhccqm8ap7fxidhxfh67b-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/sbazpkxvzplf2yfxcvq7q0f1v6qmfiva-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/mcj5lk0cqds210nnspppynfwxnqf9ilw-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/i8dxjfdkf4ipnbnqr7ws4q4hjqxmiszq-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/3kz8p0rh7h260ky00ysjsg7q07jn41i2-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(ldeck): `"nixpkgs-21.05pre287067.0d337eb6b77"`
 - nixpkgs: `/Users/ldeck/.nix-defexpr/channels/nixpkgs`
```
